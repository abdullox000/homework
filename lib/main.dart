import 'package:flutter/material.dart';
import 'package:homework/core/app/di/injection_container.dart';
import 'package:homework/features/random_dogs/presentation/provider/fox_provider.dart';
import 'package:homework/features/random_dogs/presentation/screens/random_fox_screen.dart';
import 'package:provider/provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await initDI();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => locator<FoxProvider>(),
      child: const MaterialApp(home: RandomFoxScreen()),
    );
  }
}
