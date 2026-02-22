import 'package:facebook_ui_clone/core/utils/values_manager/int_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/strings_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/padding_manager.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_cubit.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_state.dart';
import 'package:facebook_ui_clone/features/home/presentation/views/widgets/stories_reels_toggle_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

storiesAndReelsToggle() {
  return SliverToBoxAdapter(
    child: BlocBuilder<HomeCubit,HomeState>(
      builder: (context,state) {
        final cubit = context.read<HomeCubit>();
        return Padding(padding: const EdgeInsets.only(left: PaddingManager.m20,right: PaddingManager.m20,top: PaddingManager.m20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              storiesReelsToggleItem(title: StringsManager.stories,cubit:cubit,index:IntManager.indexZero),
              storiesReelsToggleItem(title: StringsManager.reels,cubit:cubit,index:IntManager.indexOne),
            ],
          ),
        );
      }
    ),
  );
}

