import 'package:dartz/dartz.dart';
import 'package:facebook_ui_clone/core/errors/my_failure.dart';
import 'package:facebook_ui_clone/core/usecase/usecase_no_params.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/story_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/repos/home_repo.dart';

class GetStoriesUseCase extends UseCaseWithNoParam<List<StoryEntity>>
{
  final HomeRepo repo;

  GetStoriesUseCase({required this.repo});

  @override
  Future<Either<MyFailure, List<StoryEntity>>> call() async{
    return await repo.getStories();
  }
}