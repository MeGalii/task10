import 'package:flutter/material.dart';

class CustomButtom extends StatelessWidget {
  const CustomButtom({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
        backgroundColor: Color(0xffE83D67),
        onPressed: (){},
      child: Text("Calculate",style: TextStyle(fontSize: 20),),
    );
  }
}
