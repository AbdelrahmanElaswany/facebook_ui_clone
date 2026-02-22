import 'package:dartz/dartz.dart';

import '../errors/my_failure.dart';

abstract class UseCaseWithNoParam<T>
{
  Future<Either<MyFailure,T>> call();
}