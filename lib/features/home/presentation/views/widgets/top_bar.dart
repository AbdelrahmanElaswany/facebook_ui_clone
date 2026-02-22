import 'package:facebook_ui_clone/core/utils/assets_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/int_manager.dart';
import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/radius_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/size_manager.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_cubit.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

topBar() {
  return BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final cubit = context.read<HomeCubit>();
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: RadiusManager.r10,right: RadiusManager.r10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  topBarItem(index: IntManager.indexZero,cubit:cubit),
                  topBarItem(index: IntManager.indexOne,cubit:cubit),
                  topBarItem(index: IntManager.indexTwo,cubit:cubit),
                  topBarItem(index: IntManager.indexThree,cubit:cubit),
                  topBarItem(index: IntManager.indexFour,cubit:cubit),
                  CircleAvatar(backgroundColor: MyColors.grey,radius: RadiusManager.r15,
                    backgroundImage: AssetImage(AssetsManager.profilePicture),
                  )
                ],
              ),
            ),
          );
        }
    );
}

topBarItem({required int index, required HomeCubit cubit})
{
  return InkWell(
    onTap: ()
    {
      cubit.clickTopBar(index);
    },
    child:
  Column(
    children: [
      Padding(
        padding: const EdgeInsets.all(RadiusManager.r10),
        child: Image.asset(cubit.topBarList[index].isChecked?cubit.topBarList[index].imageChecked :
        cubit.topBarList[index].imageUnChecked,height: SizeManager.s25,width: SizeManager.s25,),
      ),
      if(cubit.topBarList[index].isChecked)
      Container(height: SizeManager.s2,color: MyColors.facebookBlue,width: SizeManager.s30,),
    ],
  ),);
}
