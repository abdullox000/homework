import 'package:homework/core/app/typedefs/tydefs.dart';

abstract class UseCasesWithParams<T, Params> {
  ResultFuture<T> call(Params params);
}

abstract class UsecasesWithoutParams<T> {
  ResultFuture<T> call();
}