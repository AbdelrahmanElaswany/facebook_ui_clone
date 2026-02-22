
import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/radius_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/size_manager.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/reel_entity.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_cubit.dart';
import 'package:facebook_ui_clone/features/home/presentation/manager/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ReelsSection extends StatelessWidget {
  const ReelsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (_, state) => state is ReelsLoaded,
      builder: (context, state) {
        // if(state is ReelsLoaded)
        List<ReelEntity> reels = [];
        if(state is ReelsLoaded) {
          reels=state.reels;
        }
        // final cubit = context.read<HomeCubit>();
        return SliverToBoxAdapter(
          child: SizedBox(
            height: SizeManager.s350,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: reels.length,
              itemBuilder: (_, index) =>
                  InkWell(
                    onTap: (){},
                    child: Padding(
                      padding: const EdgeInsets.all(RadiusManager.r5),
                      child: Container(
                        width: SizeManager.s200,
                        decoration: BoxDecoration(
                            color: MyColors.greyShadow,
                            borderRadius: BorderRadius.all(Radius.circular(RadiusManager.r10)),
                            boxShadow: [
                              BoxShadow(color: MyColors.grey,offset: Offset(RadiusManager.r0, RadiusManager.r05),
                                  blurRadius: RadiusManager.r2)
                            ]
                        ),
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.all(Radius.circular(RadiusManager.r10)),
                              child: Image.network(reels[index].image,width: SizeManager.s200,height: SizeManager.s350,
                              fit: BoxFit.fill,),
                            ),
                            PositionedDirectional(
                              end: SizeManager.s10,
                              top: SizeManager.s10,
                              child: Icon(FontAwesomeIcons.ellipsis,color: MyColors.white,),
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
