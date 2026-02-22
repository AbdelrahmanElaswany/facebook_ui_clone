
import 'package:dartz/dartz.dart';
import 'package:facebook_ui_clone/core/errors/my_failure.dart';
import 'package:facebook_ui_clone/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/post_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/reel_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/story_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/repos/home_repo.dart';

class HomeRepoImplementation extends HomeRepo{

  final HomeRemoteDataSource remoteDataSource;

  HomeRepoImplementation({required this.remoteDataSource});

  @override
  Future<Either<MyFailure, List<PostEntity>>> getPosts() async{
    try
    {
      List<PostEntity> posts = await remoteDataSource.getPosts();
      return Right(posts);
    } catch (e)
    {
      return Left(MyFailure(e.toString()));
    }
  }

  @override
  Future<Either<MyFailure, List<ReelEntity>>> getReels() async{
    try
    {
      List<ReelEntity> reels = await remoteDataSource.getReels();
      return Right(reels);
    } catch (e)
    {
      return Left(MyFailure(e.toString()));
    }
  }

  @override
  Future<Either<MyFailure, List<StoryEntity>>> getStories() async{
    try
    {
      List<StoryEntity> stories = await remoteDataSource.getStories();
      return Right(stories);
    } catch (e)
    {
      return Left(MyFailure(e.toString()));
    }
  }

}