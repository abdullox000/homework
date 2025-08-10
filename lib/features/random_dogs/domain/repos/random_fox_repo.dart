import 'package:homework/core/app/typedefs/tydefs.dart';
import 'package:homework/features/random_dogs/domain/entities/random_fox_entity.dart';

abstract class  RandomFoxRepo {
  ResultFuture<RandomFoxEntity> getRandomDog();
}
