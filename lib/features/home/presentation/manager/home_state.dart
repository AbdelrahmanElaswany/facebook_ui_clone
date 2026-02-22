
import 'package:facebook_ui_clone/features/home/domain/entities/post_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/reel_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/story_entity.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class PostsLoading extends HomeState {}
class StoriesLoading extends HomeState {}
class ReelsLoading extends HomeState {}

class HomeChangeTopIndex extends HomeState {}

class PostsLoaded extends HomeState {
  final List<PostEntity> posts;
  PostsLoaded(this.posts);
}

class StoriesLoaded extends HomeState {
  final List<StoryEntity> stories;
  StoriesLoaded(this.stories);
}

class ReelsLoaded extends HomeState {
  final List<ReelEntity> reels;
  ReelsLoaded(this.reels);
}

class HomeFailure extends HomeState {
  final String message;
  HomeFailure(this.message);
}
