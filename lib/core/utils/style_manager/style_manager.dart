import 'package:facebook_ui_clone/core/utils/font_manager/font_weight_manager.dart';
import 'package:flutter/material.dart';


  TextStyle _getTextStyle({Color? color, required double fontSize,required FontWeight fontWeight, Paint? foreground})
  {
    return TextStyle(color: color, fontSize: fontSize,fontWeight: fontWeight,foreground:  foreground);
  }

  getMyRegularTextStyle({Color? color, required double fontSize, Paint? foreground}){
    return _getTextStyle(color: color, fontSize: fontSize,fontWeight: FontWeightManager.regular,foreground:  foreground);
  }

  getMyBoldTextStyle({Color? color, required double fontSize, Paint? foreground}){
    return _getTextStyle(color: color, fontSize: fontSize,fontWeight: FontWeightManager.regular,foreground:  foreground);
  }