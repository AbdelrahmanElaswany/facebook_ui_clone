import 'package:facebook_ui_clone/core/network/api_config.dart';
import 'package:facebook_ui_clone/features/home/data/models/post_model.dart';
import 'package:facebook_ui_clone/features/home/data/models/reel_model.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/post_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/reel_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/story_entity.dart';
import '../models/story_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<PostEntity>> getPosts();
  Future<List<StoryEntity>> getStories();
  Future<List<ReelEntity>> getReels();
}

class HomeRemoteDataSourceImplementation extends HomeRemoteDataSource{
  @override
  Future<List<PostEntity>> getPosts() async{
    var data = await ApiCallsHelper.getData(url: 'posts',);
    List<PostEntity> posts = getPostsList(data.data);
    return posts;
  }

  @override
  Future<List<ReelEntity>> getReels() async{
    var data = await ApiCallsHelper.getData(url: 'stories',);
    List<ReelEntity> reels = getReelsList(data.data);
    return reels;
  }

  @override
  Future<List<StoryEntity>> getStories() async{
    var data = await ApiCallsHelper.getData(url: 'stories',);
    List<StoryEntity> stories = getStoriesList(data.data);
    return stories;
  }


  List<PostEntity> getPostsList(data) {
    List<PostEntity> postsList=[];
    for(var post in data)
    {
      postsList.add(PostModel.fromJson(post));
    }
    return postsList;
  }
  List<ReelEntity> getReelsList(data) {
    List<ReelEntity> reelsList=[];
    for(var post in data)
    {
      ReelModel model = ReelModel.fromJson(post);
      if(model.isReel)
      {
        reelsList.add(model);
      }
    }
    return reelsList;
  }
  List<StoryEntity> getStoriesList(data) {
    List<StoryEntity> storiesList=[];
    for(var story in data)
    {
      storiesList.add(StoryModel.fromJson(story));
    }
    return storiesList;
  }

}