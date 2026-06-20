import 'package:flutter/material.dart';
import 'package:dream_atlas/styles/app_styles.dart';
import 'package:dream_atlas/styles/app_colors.dart';


class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.background,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.nightlight,
                size: 100,
                color: AppColors.yellow,
              ),
              SizedBox(height: 20),
              Text(
                'Your dreams will become stars',
                style: AppStyles.body),
            ],
          ),
        ),
      ),
    );
  }
}