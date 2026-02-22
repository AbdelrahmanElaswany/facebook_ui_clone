
import 'package:facebook_ui_clone/core/utils/assets_manager.dart';
import 'package:facebook_ui_clone/core/utils/font_manager/font_size_manager.dart';
import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/int_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/strings_manager.dart';
import 'package:facebook_ui_clone/core/utils/style_manager/style_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/radius_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/size_manager.dart';
import 'package:facebook_ui_clone/features/home/data/models/post_emoji_model.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/post_entity.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_cubit.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:see_more_text/see_more_text.dart';

class PostsSection extends StatelessWidget {
  const PostsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (_, state) => state is PostsLoaded,
      builder: (context, state) {
        List<PostEntity> posts = [];
        if(state is PostsLoaded) {
          posts=state.posts;
        }
        // final cubit = context.read<HomeCubit>();
        return SliverList(delegate: SliverChildBuilderDelegate((context, index) {
          return
            Padding(
              padding: const EdgeInsets.all(RadiusManager.r10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if(posts[index].isMemory&&!posts[index].thenNowMemory)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(StringsManager.onThisDay),
                            Text("${posts[index].memoriesYears} ${StringsManager.yearsAgo}",style:
                            getMyBoldTextStyle(color: MyColors.black, fontSize: FontSizeManager.s25)),
                            const SizedBox(height: SizeManager.s10,),
                          ],
                        ),
                        Icon(FontAwesomeIcons.xmark,size: SizeManager.s30,color: MyColors.grey,)
                      ],
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      posts[index].thenNowMemory?
                      CircleAvatar(
                        backgroundColor: MyColors.transparent,
                        child: Icon(FontAwesomeIcons.facebook,size: SizeManager.s30,color: MyColors.facebookBlue,),
                      ):
                      Row(
                        children: [
                          ClipRRect(borderRadius: BorderRadius.circular(RadiusManager.r35),
                            child: Image.network(posts[index].profilePicture,fit: BoxFit.fill,
                              height: SizeManager.s40,width: SizeManager.s40,),
                          ),
                          const SizedBox(width: SizeManager.s10,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(posts[index].name,style:
                              getMyBoldTextStyle(color: MyColors.black, fontSize: FontSizeManager.s18)),
                              Row(children: [
                                Text(posts[index].date,style: getMyRegularTextStyle(color: MyColors.grey, fontSize: FontSizeManager.s15)
                                ),
                                const SizedBox(width: SizeManager.s5,),
                                Text(StringsManager.dot,style: getMyRegularTextStyle(color: MyColors.grey, fontSize: FontSizeManager.s15)),
                                const SizedBox(width: SizeManager.s5,),
                                Icon(getPrivacyIcon(posts[index].privacy),size: SizeManager.s12,color: MyColors.grey,),
                              ],)
                            ],
                          )
                        ],
                      ),
                      if(posts[index].isMemory&&!posts[index].thenNowMemory)
                        Icon(FontAwesomeIcons.ellipsis,size: SizeManager.s30,color: MyColors.grey,),
                      if(posts[index].isMemory&&posts[index].thenNowMemory)
                        Row(
                          children: [
                            Icon(FontAwesomeIcons.ellipsis,size: SizeManager.s30,color: MyColors.grey,),
                            const SizedBox(width: SizeManager.s20,),
                            Icon(FontAwesomeIcons.xmark,size: SizeManager.s30,color: MyColors.grey,),
                          ],
                        ),
                      if(!posts[index].isMemory)
                        Row(
                          children: [
                            Icon(FontAwesomeIcons.ellipsis,size: SizeManager.s30,color: MyColors.grey,),
                            const SizedBox(width: SizeManager.s20,),
                            Icon(FontAwesomeIcons.xmark,size: SizeManager.s30,color: MyColors.grey,),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: SizeManager.s10,),
                  if(posts[index].thenNowMemory)
                    Text("${posts[index].memoriesYears} ${StringsManager.yearsAgo}",
                      style: TextStyle(
                          color: posts[index].thenNowMemory?MyColors.grey:MyColors.black,
                          fontSize: posts[index].thenNowMemory?FontSizeManager.s16:FontSizeManager.s25,
                          fontWeight: posts[index].thenNowMemory?FontWeight.normal:FontWeight.bold
                      ),),
                  if(posts[index].isMemory&&posts[index].thenNowMemory)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(StringsManager.thenNow,style: TextStyle(
                            color: MyColors.black,
                            fontSize: FontSizeManager.s25,
                            fontWeight: FontWeight.bold
                        ),),
                        Text(StringsManager.combineMemory,style: TextStyle(
                          color: MyColors.black,
                          fontSize: FontSizeManager.s18,
                        ),),
                        const SizedBox(height: SizeManager.s10,),
                        if(posts[index].hasImage&&!posts[index].isPost)
                          SizedBox(
                            height: SizeManager.s300,
                            child: Row(
                              children: [
                                Expanded(child:
                                Container(
                                  height: SizeManager.s300,
                                  color: MyColors.grey,
                                  child: Stack(
                                    children: [
                                      Image.network(posts[index].image,fit: BoxFit.fill,),
                                      PositionedDirectional(
                                        start: SizeManager.s10,
                                        top: SizeManager.s10,
                                        child:
                                        Container(
                                          decoration: BoxDecoration(
                                            color: MyColors.greyTransparent,
                                            borderRadius: BorderRadius.all(Radius.circular(RadiusManager.r10)),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(RadiusManager.r8),
                                            child: Text("${StringsManager.then} ${posts[index].memoriesDate}",
                                              style: getMyRegularTextStyle(color: MyColors.white, fontSize: FontSizeManager.s15)),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )),
                                const SizedBox(width: SizeManager.s5,),
                                Expanded(
                                    child:
                                    Container(
                                      color: MyColors.darkBlue,
                                      child: Center(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(AssetsManager.addPhoto,width: SizeManager.s70,height: SizeManager.s70,),
                                            Text(StringsManager.addPhoto,
                                              style: getMyBoldTextStyle(color: MyColors.white, fontSize: FontSizeManager.s15)
                                            ),
                                          ],
                                        ),
                                      ),
                                    )),
                              ],
                            ),
                          ),
                      ],
                    ),
                  if(!posts[index].thenNowMemory)
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(RadiusManager.r10),
                          child: Column(
                            children: [
                              SeeMoreText(text: posts[index].post,
                                maxLines: 3,
                              ),
                              if(posts[index].hasImage)
                                Container(
                                  constraints: BoxConstraints(maxHeight: SizeManager.s250),
                                  color: MyColors.grey,
                                  child: Image.network(posts[index].image),
                                ),
                              if(!posts[index].isMemory)
                                Padding(
                                  padding: const EdgeInsets.all(RadiusManager.r10),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(AssetsManager.likeBlack,height: SizeManager.s25,width: SizeManager.s25,color: MyColors.grey,),
                                          if(posts[index].likeCount!=IntManager.zeroValue)
                                            Text(posts[index].likeCount.toString()),
                                          SizedBox(width: SizeManager.s10),
                                          Image.asset(AssetsManager.comment,height: SizeManager.s25,width: SizeManager.s25,color: MyColors.grey,),
                                          if(posts[index].commentCount!=IntManager.zeroValue)
                                            Text(posts[index].commentCount.toString()),
                                          SizedBox(width: SizeManager.s10),
                                          if(posts[index].shareCount!=IntManager.zeroValue)
                                            Image.asset(AssetsManager.share,height: SizeManager.s25,width: SizeManager.s25,color: MyColors.grey,),
                                          Text(posts[index].shareCount.toString()),
                                          SizedBox(width: SizeManager.s10),
                                        ],
                                      ),
                                      if(posts[index].emojis.isNotEmpty)
                                      Row(children: getEmojis(posts[index].emojis),),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            );
        },
          childCount: posts.length,));
      },
    );
  }

  getEmojis(List<PostEmojis> emojis) {
    emojis.sort((b, a) => a.count.compareTo(b.count));
    List<Widget> emojiList = [];
    for(int i=0;i<emojis.length;i++)
    {
      if(i<IntManager.maxNoEmojis)
      {
        emojiList.add(Image.asset(getEmojiAsset(emojis[i].name),height: SizeManager.s20,width: SizeManager.s20,));
      }
      else
      {
          break;
      }
    }

    return emojiList;
  }

  String getEmojiAsset(String emoji) {
    String emojiAsset="";
    switch(emoji)
    {
      case "heart":
        emojiAsset = AssetsManager.heart;
        break;
      case "sad":
        emojiAsset = AssetsManager.sad;
        break;
      case "like":
        emojiAsset = AssetsManager.like;
        break;
      case "smile":
        emojiAsset = AssetsManager.smile;
        break;
      case "angry":
        emojiAsset = AssetsManager.angry;
        break;
      case "oh":
        emojiAsset = AssetsManager.oh;
        break;
    }
    return emojiAsset;
  }

  IconData getPrivacyIcon(String privacy) {
    switch(privacy)
    {
      case "friends":
        return FontAwesomeIcons.userGroup;
      case "me":
        return FontAwesomeIcons.lock;
    }

    return FontAwesomeIcons.earthAmericas;
  }
}
