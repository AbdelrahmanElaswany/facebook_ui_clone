import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/radius_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/size_manager.dart';
import 'package:flutter/material.dart';

sectorDivider({required double thickness}) {
  return SliverToBoxAdapter(
    child: Divider(height: SizeManager.s1,color: MyColors.grey,thickness: thickness,),
  );
}
sectorDividerWithShadow() {
  return SliverToBoxAdapter(
    child:
    Container(
      decoration:
      BoxDecoration(
        color: MyColors.white,
        boxShadow: [
          BoxShadow(
            color: MyColors.greyShadow,
            blurRadius: RadiusManager.r10,
            spreadRadius: RadiusManager.r2,
            offset: Offset(RadiusManager.r0, RadiusManager.r10),
          ),
        ],
      ), child: Divider(height: SizeManager.s1,color: MyColors.grey,thickness: SizeManager.s0,),
    ),
  );
}