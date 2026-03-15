import 'package:flutter/material.dart';
import '../../constant/app_colors.dart' as AppColors;

class RecipientScreen extends StatelessWidget {
  const RecipientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title:Text('Recepient Screen', style: TextStyle(color: AppColors.whiteColor, fontSize: 20)),
        centerTitle: true,
        elevation: 6,
        backgroundColor: AppColors.primaryColor,
      ),



    );
  }
}