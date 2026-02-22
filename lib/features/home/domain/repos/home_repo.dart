import 'package:dartz/dartz.dart';
import 'package:facebook_ui_clone/core/errors/my_failure.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/post_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/reel_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/story_entity.dart';

abstract class HomeRepo
{
  Future<Either<MyFailure,List<StoryEntity>>> getStories();
  Future<Either<MyFailure,List<PostEntity>>> getPosts();
  Future<Either<MyFailure,List<ReelEntity>>> getReels();
}