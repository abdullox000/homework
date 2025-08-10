import 'package:dartz/dartz.dart';
import 'package:homework/core/app/exceptions/app_exceptions.dart';

typedef ResultFuture<T> = Future<Either<ServerException, T>>;

typedef DataMap = Map<String, dynamic>;

typedef ListDataMap = List<DataMap>;
