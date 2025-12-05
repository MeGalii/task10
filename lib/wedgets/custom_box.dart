import 'package:flutter/material.dart';

class CustomBox extends StatelessWidget {
  final String tittle;
  final IconData iconData;
  final bool isActive ;
  final void Function()? onTap;
  const CustomBox({super.key , required this.tittle , required this.iconData , required this.isActive ,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(25),
          decoration:BoxDecoration(
            color: isActive? Color(0xffE83D67):Color(0xff24263B),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            children: [
              Icon(iconData , size: 96,),
              Text(tittle),
            ],
          ),
        ),
      )
    );
  }
}

