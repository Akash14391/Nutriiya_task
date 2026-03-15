import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_nutriiya/core/providers/bottom_nav_bar_provider.dart';
import 'package:task_nutriiya/Persentation/dashboard/home_screen.dart';
import 'package:task_nutriiya/Persentation/history/history_screen.dart';
import 'package:task_nutriiya/Persentation/profile/profile_screen.dart';
import 'package:task_nutriiya/Persentation/recipent/recipent_screen.dart';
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
      body: screenWidget(controller.selectedPage),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: controller.selectedPage == 2
            ? AppColors.primaryColor
            : AppColors.greyColor,
        shape: const CircleBorder(),
        onPressed: () => controller.changePage(2),
        child: Icon(
          Icons.add,
          color: controller.selectedPage == 2
              ? Colors.white
              : AppColors.whiteColor,
          size: 28,
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 15,
        child: SizedBox(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Home
              _navItem(
                icon: Icons.home,
                label: "Home",
                selected: controller.selectedPage == 0,
                onTap: () => controller.changePage(0),
              ),
              _navItem(
                icon: Icons.people,
                label: "Family Tree",
                selected: controller.selectedPage == 1,
                onTap: () => controller.changePage(1),
              ),
              const SizedBox(width: 60),
              _navItem(
                icon: Icons.history,
                label: "DNA",
                selected: controller.selectedPage == 3,
                onTap: () => controller.changePage(3),
              ),
              _navItem(
                icon: Icons.person,
                label: "Profile",
                selected: controller.selectedPage == 4,
                onTap: () => controller.changePage(4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: selected ? AppColors.primaryColor : AppColors.greyColor,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: selected ? AppColors.primaryColor : AppColors.greyColor,
            ),
          ),
        ],
      ),
    );
  }
}
