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
      leading: const Icon(Icons.menu),
      title: Text(currentMonth),
      centerTitle: true,
      actions: const [Icon(Icons.account_circle), SizedBox(width: 16)],
    );
  }
}
