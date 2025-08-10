  import 'package:chewie/chewie.dart';
  import 'package:flutter/material.dart';
  import 'package:homework/features/random_dogs/presentation/provider/fox_provider.dart';
  import 'package:provider/provider.dart';
  import 'package:video_player/video_player.dart';

  class RandomFoxScreen extends StatefulWidget {
    const RandomFoxScreen({super.key});

    @override
    State<RandomFoxScreen> createState() => _RandomFoxScreenState();
  }

  class _RandomFoxScreenState extends State<RandomFoxScreen> {
    VideoPlayerController? videoPlayerController;
    ChewieController? chewieController;

    @override
    void didChangeDependencies() {
      super.didChangeDependencies();
      final foxProvider = Provider.of<FoxProvider>(context);

      final link = foxProvider.fox?.link;

      if (link != null && link.endsWith('.mp4')) {
        _initializeVideo(link);
      }
    }

    Future<void> _initializeVideo(String link) async {
      await _disposeControllers(); 

      videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(link));
      await videoPlayerController!.initialize();

      chewieController = ChewieController(
        videoPlayerController: videoPlayerController!,
        autoPlay: true,
        looping: true,
      );

      if (mounted) setState(() {});
    }

    Future<void> _disposeControllers() async {
      await videoPlayerController?.dispose();
      chewieController?.dispose();
      videoPlayerController = null;
      chewieController = null;
    }

    @override
    void dispose() {
      _disposeControllers();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) {
      final dogProvider = Provider.of<FoxProvider>(context);

      final isVideo = dogProvider.fox?.link?.endsWith('.mp4') ?? false;

      return Scaffold(
        appBar: AppBar(title: const Text('Random Fox Viewer'), centerTitle: true),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (dogProvider.isLoading)
                  const CircularProgressIndicator()
                else if (dogProvider.errorMessage != null)
                  Text(
                    dogProvider.errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  )
                else if (isVideo && chewieController != null)
                  AspectRatio(
                    aspectRatio: videoPlayerController!.value.aspectRatio,
                    child: Chewie(controller: chewieController!),
                  )
                else if (dogProvider.fox?.image != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      dogProvider.fox!.image!,
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Text("Failed to load image"),
                    ),
                  )
                else
                  const Text("No Fox yet."),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () async {
                    await dogProvider.getRandomFox();
                    if (dogProvider.fox?.image?.endsWith('.mp4') ?? false) {
                      await _initializeVideo(dogProvider.fox!.image!);
                    }
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Fetch New Fox'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                if (dogProvider.fox?.image != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Column(
                      children: [
                        Text(
                          "File size: ${(dogProvider.fox!.image!)} KB",
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                        Text(
                          "File size: ${(dogProvider.fox!.image!.endsWith(".mp4")) ? "video" : "image"} ",
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }
  }
