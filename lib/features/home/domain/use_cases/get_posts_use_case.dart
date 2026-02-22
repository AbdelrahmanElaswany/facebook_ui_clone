
import 'package:dartz/dartz.dart';
import 'package:facebook_ui_clone/core/errors/my_failure.dart';
import 'package:facebook_ui_clone/core/usecase/usecase_no_params.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/post_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/repos/home_repo.dart';

class GetPostsUseCase extends UseCaseWithNoParam<List<PostEntity>>
{
  final HomeRepo repo;

  GetPostsUseCase({required this.repo});

  @override
  Future<Either<MyFailure, List<PostEntity>>> call() async{
    return await repo.getPosts();
  }


}