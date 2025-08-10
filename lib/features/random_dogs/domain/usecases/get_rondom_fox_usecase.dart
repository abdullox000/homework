import 'package:homework/core/app/typedefs/tydefs.dart';
import 'package:homework/core/app/usecases/usecases.dart';
import 'package:homework/features/random_dogs/domain/entities/random_fox_entity.dart';
import 'package:homework/features/random_dogs/domain/repos/random_fox_repo.dart';

class GetRandomFoxUsecase extends UsecasesWithoutParams<RandomFoxEntity> {
  final RandomFoxRepo randomFoxRepo;

  GetRandomFoxUsecase({required this.randomFoxRepo});
  @override
  ResultFuture<RandomFoxEntity> call() async {
    return await randomFoxRepo.getRandomDog();
  }
}
