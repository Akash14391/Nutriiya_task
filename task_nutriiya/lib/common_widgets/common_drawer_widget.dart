import 'package:flutter/material.dart';
import 'package:task_nutriiya/constant/app_colors.dart' as AppColors;
import 'drawer_menu_item.dart';

class CommonDrawer extends StatelessWidget {
  const CommonDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              color: AppColors.primaryColor,
              child: const Text(
                "Menu",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: [
                  DrawerMenuItem(
                    icon: Icons.home,
                    title: "Home",
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  DrawerMenuItem(
                    icon: Icons.people,
                    title: "Family Tree",
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  DrawerMenuItem(
                    icon: Icons.history,
                    title: "DNA",
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  DrawerMenuItem(
                    icon: Icons.person,
                    title: "Profile",
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
