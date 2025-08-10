import 'package:dartz/dartz.dart';
import 'package:homework/core/app/exceptions/app_exceptions.dart';
import 'package:homework/core/app/typedefs/tydefs.dart';
import 'package:homework/features/random_dogs/data/mapper/fox_mapper.dart';
import 'package:homework/features/random_dogs/data/source/random_fox_remote_datasource.dart';
import 'package:homework/features/random_dogs/domain/entities/random_fox_entity.dart';
import 'package:homework/features/random_dogs/domain/repos/random_fox_repo.dart';

class RandomFoxRepoImpl implements RandomFoxRepo {
  final RandomFoxRemoteDatasource randomDogsRemoteDatasource;

  RandomFoxRepoImpl({required this.randomDogsRemoteDatasource});
  @override
  ResultFuture<RandomFoxEntity> getRandomDog() async {
    try {
      final result = await randomDogsRemoteDatasource.getRandomFox();
      return Right(FoxMapper.toEntity(result));
    } on ServerException catch (e) {
      return Left(e);
    }
  }
}
