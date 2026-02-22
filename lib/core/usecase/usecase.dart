import 'package:dartz/dartz.dart';
import '../errors/my_failure.dart';

abstract class UseCase<T,Param>
{
  Future<Either<MyFailure,T>> call(Param param);
}