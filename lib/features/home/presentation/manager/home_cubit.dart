
import 'package:facebook_ui_clone/core/utils/assets_manager.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/post_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/reel_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/story_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/top_bar_item_entity.dart';
import 'package:facebook_ui_clone/features/home/domain/use_cases/get_posts_use_case.dart';
import 'package:facebook_ui_clone/features/home/domain/use_cases/get_reels_use_case.dart';
import 'package:facebook_ui_clone/features/home/domain/use_cases/get_stories_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_state.dart';

class HomeCubit extends Cubit<HomeState>
{
  HomeCubit({required this.getPostsUseCase,required this.getStoriesUseCase,required this.getReelsUseCase})
      : super(HomeInitial());

  final GetPostsUseCase getPostsUseCase;
  final GetStoriesUseCase getStoriesUseCase;
  final GetReelsUseCase getReelsUseCase;

  final List<TopBarItemEntity> topBarList = [
    TopBarItemEntity(name: "Home", index: 0, imageChecked: AssetsManager.homeChecked,
        imageUnChecked: AssetsManager.homeUnchecked, isChecked: true),
    TopBarItemEntity(name: "Reels", index: 1, imageChecked: AssetsManager.reelsChecked,
        imageUnChecked: AssetsManager.reelsUnchecked, isChecked: false),
    TopBarItemEntity(name: "Friends", index: 2, imageChecked: AssetsManager.friendsChecked,
        imageUnChecked: AssetsManager.friendsUnchecked, isChecked: false),
    TopBarItemEntity(name: "Market Place", index: 3, imageChecked: AssetsManager.marketPlaceChecked,
        imageUnChecked: AssetsManager.marketPlaceUnchecked, isChecked: false),
    TopBarItemEntity(name: "Notification", index: 4, imageChecked: AssetsManager.notificationChecked,
        imageUnChecked: AssetsManager.notificationUnchecked, isChecked: false),
  ];

  final List<bool> storiesReelsToggle = [true,false];

  Future<void> load() async {
    emit(StoriesLoading());
    var postResponse = await getPostsUseCase();
    var storiesResponse = await getStoriesUseCase();
    var reelsResponse = await getReelsUseCase();

    postResponse.fold((failure)
    {
      // showDialogBoxWithText("ERROR", failure.errMessage);
    }, (List<PostEntity> posts) {
      emit(PostsLoaded(posts));
    });

    storiesResponse.fold((failure) {
      // showDialogBoxWithText("ERROR", failure.errMessage);
    }, (List<StoryEntity> stories) {
      emit(StoriesLoaded(stories));
    });

    reelsResponse.fold((failure) {
      // showDialogBoxWithText("ERROR", failure.errMessage);
    }, (List<ReelEntity> reels) {
      emit(ReelsLoaded(reels));
    });

  }

  clickTopBar(int index)
  {
    for(int i=0;i<topBarList.length;i++)
    {
      topBarList[i].isChecked = false;
    }
    topBarList[index].isChecked = true;
    emit(HomeChangeTopIndex());
  }
  toggleStoriesReels(int index)
  {
    for(int i=0;i<storiesReelsToggle.length;i++)
    {
      storiesReelsToggle[i] = false;
    }
    storiesReelsToggle[index] = true;
    emit(HomeChangeTopIndex());
  }
}
