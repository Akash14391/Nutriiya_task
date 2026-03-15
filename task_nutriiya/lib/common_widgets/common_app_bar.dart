import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_nutriiya/constant/app_colors.dart' as AppColors;

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const CommonAppBar({super.key, required this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actionsPadding: EdgeInsets.zero,
      backgroundColor: AppColors.primaryColor,
      elevation: 4,
      toolbarHeight: 80,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Image.asset("assets/icons/logo.png", height: 35),
                Text(
                  "Kintree",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.whiteColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(
            CupertinoIcons.chat_bubble,
            color: AppColors.whiteColor,
            size: 28,
          ),
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        IconButton(
          icon: const Icon(
            CupertinoIcons.search,
            color: AppColors.whiteColor,
            size: 28,
          ),
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        IconButton(
          icon: const Icon(
            CupertinoIcons.bell,
            color: AppColors.whiteColor,
            size: 28,
          ),
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        IconButton(
          icon: const Icon(Icons.menu, color: AppColors.whiteColor, size: 28),
          onPressed: () {
            scaffoldKey.currentState?.openEndDrawer();
          },
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}
