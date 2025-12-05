import 'package:flutter/material.dart';

class CastomAppBar extends StatelessWidget implements PreferredSizeWidget{
  const CastomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
        title: Text("BMI Calcoulate",
        style: TextStyle(
          color: Color(0xffffffff),
          fontWeight: FontWeight.w600,
          fontSize: 20,
        ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff24263B),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
