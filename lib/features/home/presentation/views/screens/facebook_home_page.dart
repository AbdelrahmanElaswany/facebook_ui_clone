
import 'package:facebook_ui_clone/core/di/di.dart';
import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/app_bar.dart';
import '../widgets/dividers.dart';
import '../widgets/posts_section.dart';
import '../widgets/reel_header.dart';
import '../widgets/reels_section.dart';
import '../widgets/stories_reels_toggle.dart';
import '../widgets/stories_section.dart';
import '../widgets/top_bar.dart';
import '../widgets/what_on_your_mind_section.dart';

class FacebookHomePage extends StatefulWidget {
  const FacebookHomePage({super.key});

  @override
  State<FacebookHomePage> createState() => _FacebookHomePageState();
}

class _FacebookHomePageState extends State<FacebookHomePage> {

  @override
  Widget build(BuildContext context) {
    final cubit = sl<HomeCubit>()..load();

    return Scaffold(
        backgroundColor: MyColors.white,
        body:
        BlocProvider.value(
          value:  cubit,
          child: CustomScrollView(
            physics: BouncingScrollPhysics(),
            slivers: [
              appBar(),
              topBar(),
              sectorDivider(thickness: 0),
              whatsOnYourMind(),
              storiesAndReelsToggle(),
              sectorDividerWithShadow(),
              StoriesSection(),
              sectorDivider(thickness: 2),
              PostsSection(),
              sectorDivider(thickness: 2),
              reelHeader(),
              ReelsSection()
            ],
          ),
        )
    );
  }
}
