import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    String currentMonth = DateFormat.yMMMM('id').format(DateTime.now());

    return AppBar(
      backgroundColor: Colors.lightGreen.shade50,
      surfaceTintColor: const Color.fromRGBO(0, 0, 0, 0),
      scrolledUnderElevation: 0,
      title: Text(currentMonth),
      centerTitle: true,
    );
  }
}
