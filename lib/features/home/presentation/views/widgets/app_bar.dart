import 'package:facebook_ui_clone/core/utils/font_manager/font_size_manager.dart';
import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/radius_manager.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/strings_manager.dart';
import 'package:facebook_ui_clone/core/widgets/icon_button_item.dart';
import 'package:facebook_ui_clone/core/utils/style_manager/style_manager.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

appBar() {
  return
    SliverAppBar(
      expandedHeight: RadiusManager.r50,
      pinned: true,
      stretch: true,
      backgroundColor: MyColors.white,
      title: Text(StringsManager.title,style: getMyBoldTextStyle(color: MyColors.facebookBlue, fontSize: FontSizeManager.s30)),
      leading: iconButton(icon:Icon(FontAwesomeIcons.bars)),
      titleSpacing: RadiusManager.r0,
      actions: [
        iconButton(icon:Icon(FontAwesomeIcons.circlePlus)),
        iconButton(icon:Icon(FontAwesomeIcons.magnifyingGlass)),
        iconButton(icon:Icon(FontAwesomeIcons.facebookMessenger)),
      ],
    );
}
