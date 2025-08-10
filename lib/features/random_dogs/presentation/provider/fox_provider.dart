import 'package:flutter/material.dart';

import 'package:homework/features/random_dogs/domain/entities/random_fox_entity.dart';
import 'package:homework/features/random_dogs/domain/usecases/get_rondom_fox_usecase.dart';

class FoxProvider extends ChangeNotifier {
  bool isLoading = false;

  RandomFoxEntity? fox;

  String? errorMessage;

  GetRandomFoxUsecase randomFoxUsecase;

  FoxProvider({required this.randomFoxUsecase});

  Future<void> getRandomFox() async {
    errorMessage = null;
    notifyListeners();
    isLoading = true;
    final result = await randomFoxUsecase();
    result.fold(
      (l) {
        errorMessage = l.message;
        notifyListeners();
      },
      (foxData) {
        fox = foxData;
        notifyListeners();
      },
    );
    isLoading = false;
    notifyListeners();
  }
}
