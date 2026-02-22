import 'package:facebook_ui_clone/core/utils/assets_manager.dart';
import 'package:facebook_ui_clone/core/utils/font_manager/font_size_manager.dart';
import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/strings_manager.dart';
import 'package:facebook_ui_clone/core/utils/style_manager/style_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/radius_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/size_manager.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

reelHeader() {
  return SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.all(RadiusManager.r10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(AssetsManager.reelsChecked,color: MyColors.black,height: SizeManager.s25,width: SizeManager.s25,),
              SizedBox(width: SizeManager.s5,),
              Text(StringsManager.reels,style: getMyRegularTextStyle(color: MyColors.black, fontSize: FontSizeManager.s20)),
            ],
          ),
          Icon(FontAwesomeIcons.ellipsis,size: SizeManager.s30,color: MyColors.grey,)
        ],
      ),
    ),
  );
}
