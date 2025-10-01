import 'package:flutter/material.dart';

class Navbar extends StatelessWidget implements PreferredSizeWidget {
  final String imageUrl;
  final double height;

  const Navbar({
    super.key,
    required this.imageUrl,
    required this.height,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0XFF000000),
      elevation: 4,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(imageUrl),
      )
     );
  }
}
