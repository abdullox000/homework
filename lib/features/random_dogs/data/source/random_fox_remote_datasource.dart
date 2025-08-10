import 'package:homework/core/app/exceptions/app_exceptions.dart';
import 'package:homework/features/random_dogs/data/models/random_fox_model.dart';
import 'package:dio/dio.dart';

abstract class RandomFoxRemoteDatasource {
  Future<RandomFoxModel> getRandomFox();
}

class RandomFoxRemoteDatasourceImpl implements RandomFoxRemoteDatasource{
  final Dio dio;
  
  RandomFoxRemoteDatasourceImpl({required this.dio});
  @override
  Future<RandomFoxModel> getRandomFox() async{
    try {
      final response = await dio.get("https://randomfox.ca/floof/");
      if (response.statusCode == 200) {
        return RandomFoxModel.fromJson(response.data);
      }
      throw ServerException(
        message: response.statusMessage.toString(),
        statusCode: response.statusCode!,
      );
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }
}