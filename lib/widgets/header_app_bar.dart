import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class HeaderAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String judul;

  const HeaderAppBar({super.key, required this.judul});

  @override
  Size get preferredSize => const Size.fromHeight(76);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 76,
      title: Text(
        judul,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
          fontSize: 22,
          color: AppColors.krem,
        ),
      ),
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.krem,
      elevation: 0,
      scrolledUnderElevation: 0,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.teal, AppColors.tealGelap],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
          border: Border(
            bottom: BorderSide(color: AppColors.cokelatTua, width: 2),
          ),
        ),
      ),
    );
  }
}