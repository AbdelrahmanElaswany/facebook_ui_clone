
import 'package:dartz/dartz.dart';
import 'package:facebook_ui_clone/core/errors/my_failure.dart';
import 'package:facebook_ui_clone/core/usecase/usecase_no_params.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/reel_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/repos/home_repo.dart';

class GetReelsUseCase extends UseCaseWithNoParam<List<ReelEntity>>
{
  final HomeRepo repo;

  GetReelsUseCase({required this.repo});

  @override
  Future<Either<MyFailure, List<ReelEntity>>> call() async{
    return await repo.getReels();
  }
}