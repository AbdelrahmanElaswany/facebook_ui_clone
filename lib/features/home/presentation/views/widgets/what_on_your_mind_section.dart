
import 'package:facebook_ui_clone/core/utils/assets_manager.dart';
import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/int_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/radius_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/size_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/strings_manager.dart';
import 'package:flutter/material.dart';
whatsOnYourMind() {
  return SliverToBoxAdapter(
    child: Padding(padding: const EdgeInsets.only(left: RadiusManager.r10,right: RadiusManager.r10,top: RadiusManager.r20),
      child: Row(
        children: [
          Expanded(flex: IntManager.flexOne,child: Padding(
            padding: const EdgeInsets.all(RadiusManager.r5),
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(RadiusManager.r35)),
              child: Image.asset(AssetsManager.profilePicture,fit: BoxFit.fitHeight,),),
          ),),
          Expanded(flex: IntManager.flexFour,child: Container(
            decoration: BoxDecoration(border: Border.all(color: MyColors.grey),
              borderRadius: BorderRadius.all(Radius.circular(RadiusManager.r25)),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(RadiusManager.r20,RadiusManager.r10,RadiusManager.r20,RadiusManager.r10),
              child: Text(StringsManager.onYourMind,
                style: TextStyle(color: MyColors.black,fontWeight: FontWeight.w500),
              ),
            ),
          )),
          Expanded(
            flex: IntManager.flexOne,
            child: InkWell(
              child: Image.asset(AssetsManager.pickImage,height: SizeManager.s35,width: SizeManager.s35,),
              onTap: (){},
            ),
          ),
        ],
      ),
    ),
  );
}
