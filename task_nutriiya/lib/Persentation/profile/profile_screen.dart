import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_storage/get_storage.dart';

import '../../constant/app_colors.dart' as AppColors;

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Profile Screen',
          style: TextStyle(color: AppColors.whiteColor, fontSize: 20),
        ),
        centerTitle: true,
        elevation: 6,
        backgroundColor: AppColors.primaryColor,
      ),
      body: Column(children: [
         
        ],
      ),
    );
  }
}
