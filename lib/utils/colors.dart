import 'package:flutter/material.dart';

class AppColors {
  //Onboarding page
  // 0xFF - 100% , 0x80 - 50%, 0x00 - 0% opacity
  static const Color backgroundColor = Color(0xffFFFFFF);
  static final Color skipColor = Color(0xff000000).withValues(alpha: 0.44); 
  static final Color selectedSlider = Color(0xff000000).withValues(alpha: 0.87);
  static const Color nonSelectedSlider = Color(0xff7C7878);
  static final Color mainText = Color(0xff000000).withValues(alpha:0.87);
  static final Color secondaryText = Color(0xff161616).withValues(alpha: 0.87);
  static final Color backTextButton = Color(0xff050A30).withValues(alpha: .5);
  static const Color nextButtonBg = Color(0xff050A30);
  static const Color nextButtonText = Color(0xffFFFFFF);
}