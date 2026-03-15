import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_nutriiya/core/providers/bottom_nav_bar_provider.dart';
import 'package:task_nutriiya/Persentation/dashboard/home_screen.dart';
import 'package:task_nutriiya/Persentation/history/history_screen.dart';
import 'package:task_nutriiya/Persentation/profile/profile_screen.dart';
import 'package:task_nutriiya/Persentation/recipent/recipent_screen.dart';
import 'package:task_nutriiya/constant/App_assets.dart';
import 'package:task_nutriiya/constant/app_colors.dart' as AppColors;

class BottomNavBarScreen extends StatelessWidget {
  const BottomNavBarScreen({super.key});

  Widget screenWidget(int index) {
    switch (index) {
      case 0:
        return HomeScreen();
      case 1:
        return RecipientScreen();
      case 2:
        return SizedBox();
      case 3:
        return HistoryScreen();
      case 4:
        return ProfileScreen();
      default:
        return Center(child: Text(""));
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<BottomNavBarProvider>(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton.large(
        backgroundColor: AppColors.primaryColor,
        shape: const CircleBorder(),
        child: Icon(Icons.add),
        onPressed: () {},
      ),
      body: screenWidget(controller.selectedPage),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.greyColor,
        currentIndex: controller.selectedPage,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Recipient"),
          BottomNavigationBarItem(icon: Icon(Icons.send), label: "Send"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],

        onTap: (index) {
          controller.changePage(index);
        },
      ),
    );
  }
}
