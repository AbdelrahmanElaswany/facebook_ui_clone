import 'package:facebook_ui_clone/core/utils/font_manager/font_size_manager.dart';
import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/core/utils/style_manager/style_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/int_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/size_manager.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_cubit.dart';
import 'package:flutter/material.dart';

storiesReelsToggleItem({required String title, required HomeCubit cubit,required int index})
{
  return Expanded
    (
      flex: IntManager.flexOne,
      child:
      InkWell(onTap: ()
        {
          cubit.toggleStoriesReels(index);
        },
          child:
          Column(
            children: [
              Text(title,style:
              getMyBoldTextStyle(
                  color: cubit.storiesReelsToggle[index]? MyColors.facebookBlue:
                  MyColors.grey, fontSize: FontSizeManager.s15),),
              if(cubit.storiesReelsToggle[index])
                Container(height: SizeManager.s2,color: MyColors.facebookBlue,),
            ],
          ),
        )
  );
}