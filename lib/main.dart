import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:on_boarding_page/utils/colors.dart' ;
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // no AppBar
        backgroundColor: AppColors.backgroundColor,
        body: Column(
          children: [
            
           Row(
             children: [
               SafeArea(bottom: false, child: Padding(
                 padding: EdgeInsets.only(left: 24.0),
                 child: Text('SKIP', style: 
                 TextStyle(
                  color: AppColors.skipColor, 
                  fontSize: 16.0, 
                  fontFamily: 'Lato', 
                  fontWeight: FontWeight.w400,
                  ),
                  ),
               ),
               ),
             ],
           ),
           Image.asset(
            'assets/images/on-boarding-image1.png',
            width: 367.5,
            height: 273.83,
            ),
            SizedBox(height: 57.17),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SliderContainer(sliderColor: AppColors.selectedSlider,),
                SizedBox(width: 8),
                SliderContainer(sliderColor: AppColors.nonSelectedSlider,),
                SizedBox(width: 8),
                SliderContainer(sliderColor: AppColors.nonSelectedSlider,)
              ],
            ),
            SizedBox(height: 50),
            Text('Manage your tasks', 
            textAlign: TextAlign.center, 
            style: TextStyle(
              fontFamily: 'Lato', 
              fontSize: 32, 
              fontWeight: FontWeight.w700, 
              color: AppColors.mainText)
              ),
              SizedBox(height: 42),
              Text('You can easily manage all of your daily \n tasks in DoMe for free',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Lato',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.secondaryText
              ),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 62.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  
                  children: [
                    TextButton(onPressed: () {},  child: Text('BACK', 
                    style: TextStyle(
                      color: AppColors.backTextButton,
                      fontFamily: 'Lato',
                      fontSize: 16,  
                      fontWeight: FontWeight.w400
                      ),
                      ),
                      ),
                    ElevatedButton(onPressed: () {}, 
                    style: ElevatedButton.styleFrom(
                      fixedSize: Size(90, 48), 
                      backgroundColor: AppColors.nextButtonBg,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10.0)
                      )
                      ), 
                      child: Text('NEXT',
                    style: TextStyle(
                      color: AppColors.nextButtonText,
                      fontFamily: 'Lato',
                      fontSize: 16,
                      fontWeight: FontWeight.w400
                    ),
                    ), 
                    ),
                    ],
                ),
              )
           ],
        ),
      ),
    );
  }
}

class SliderContainer extends StatelessWidget {
  final Color sliderColor;
  const SliderContainer({
     required this.sliderColor, 
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26.28,
      height: 4,
      decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(56), 
      color: sliderColor
      ),
    );
  }
}