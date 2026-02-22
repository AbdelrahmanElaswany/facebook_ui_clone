import 'package:facebook_ui_clone/core/utils/font_manager/font_size_manager.dart';
import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/core/utils/style_manager/style_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/int_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/radius_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/size_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/strings_manager.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/story_entity.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_cubit.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (_, state) => state is StoriesLoaded,
      builder: (context, state) {
        List<StoryEntity> stories = [];
        if(state is StoriesLoaded) {
          stories=state.stories;
        }
        return SliverToBoxAdapter(
          child: SizedBox(
            height: SizeManager.s235,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: stories.length,
              itemBuilder: (_, index) =>
                  InkWell(
                    onTap: (){},
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(bottom: SizeManager.s10,top: SizeManager.s20,
                          start: SizeManager.s5,end: SizeManager.s5),
                      child: Container(
                        height: SizeManager.s205,
                        width: SizeManager.s110,
                        decoration: BoxDecoration(
                            color: MyColors.greyShadow,
                            borderRadius: BorderRadius.all(Radius.circular(RadiusManager.r10)),
                            boxShadow: [
                              BoxShadow(color: MyColors.grey,offset: Offset(RadiusManager.r0, RadiusManager.r05), blurRadius: RadiusManager.r2)
                            ]
                        ),
                        child: Stack(
                          children: [
                            Container(
                              height: stories[index].hasCreateButton?SizeManager.s125:SizeManager.s205,
                              decoration: BoxDecoration(
                                  color: MyColors.grey,
                                  borderRadius:
                                  stories[index].hasCreateButton?
                                  BorderRadiusDirectional.only(
                                    topStart: Radius.circular(RadiusManager.r10),
                                    topEnd: Radius.circular(RadiusManager.r10),
                                  ):
                                  BorderRadiusDirectional.all(Radius.circular(RadiusManager.r10))
                              ),
                              child: ClipRRect(
                                  borderRadius:
                                  stories[index].hasCreateButton?
                                  BorderRadiusDirectional.only(
                                    topStart: Radius.circular(RadiusManager.r10),
                                    topEnd: Radius.circular(RadiusManager.r10),
                                  ):
                                  BorderRadiusDirectional.all(Radius.circular(RadiusManager.r10)),
                                  child: Image.network(stories[index].image,fit: BoxFit.fitHeight,)),
                            ),
                            if(!stories[index].hasCreateButton)
                              PositionedDirectional(
                                  top: SizeManager.s10,
                                  start: SizeManager.s10,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: MyColors.transparent,
                                      border: Border.all(color: MyColors.facebookBlue),
                                      borderRadius: BorderRadius.all(Radius.circular(RadiusManager.r25)),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(RadiusManager.r2),
                                      child:
                                      CircleAvatar(
                                        backgroundColor: MyColors.grey,
                                        radius: RadiusManager.r15,
                                        backgroundImage: NetworkImage(stories[index].profilePicture),
                                      ),
                                    ),
                                  )
                              ),
                            if(!stories[index].hasCreateButton)
                              PositionedDirectional(
                                  start: SizeManager.s10,
                                  bottom: SizeManager.s20,
                                  child:
                                  SizedBox(
                                    width: SizeManager.s100,
                                    child:
                                    Stack(
                                      children: <Widget>[
                                        Text(
                                          stories[index].isMe?
                                          StringsManager.yourStory: stories[index].name,
                                          style:
                                          getMyBoldTextStyle(fontSize: FontSizeManager.s20,foreground:
                                          Paint()..style = PaintingStyle.stroke..strokeWidth = SizeManager.s1
                                            ..color = MyColors.black),
                                          maxLines: IntManager.maxStoryLines,
                                        ),
                                        Text(
                                          stories[index].isMe?
                                          StringsManager.yourStory: stories[index].name,
                                          style: getMyBoldTextStyle(fontSize: FontSizeManager.s20,color: MyColors.white),
                                          maxLines: IntManager.maxStoryLines,
                                        ),
                                      ],
                                    )

                                  )
                              ),
                            if(stories[index].hasCreateButton)
                              PositionedDirectional(
                                  start: SizeManager.s5,
                                  bottom: SizeManager.s20,
                                  child:
                                  SizedBox(
                                    width: SizeManager.s100,
                                    child: Text(
                                      StringsManager.createStory,
                                      style: getMyBoldTextStyle(fontSize: FontSizeManager.s18),
                                    ),
                                  )
                              ),
                            if(stories[index].hasCreateButton)
                              PositionedDirectional(
                                  top: SizeManager.s100,
                                  start: SizeManager.s30,
                                  child:
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(RadiusManager.r35)),
                                      border: Border.all(color: MyColors.white,width: RadiusManager.r2),
                                    ),
                                    child: CircleAvatar(
                                      backgroundColor: MyColors.facebookBlue,
                                      child: Icon(FontAwesomeIcons.plus,color: MyColors.white,
                                      ),
                                    ),
                                  )
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
            ),
          ),
        );
      },
    );
  }
}
