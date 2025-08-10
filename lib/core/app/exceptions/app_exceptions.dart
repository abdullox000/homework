class CustomException implements Exception{
  final String message;
  final int statusCode;

  CustomException({required this.message, required this.statusCode});
}

class ServerException extends CustomException{
  ServerException({required super.message, required super.statusCode});
}

class CacheException extends CustomException{
  CacheException({required super.message, required super.statusCode});
}