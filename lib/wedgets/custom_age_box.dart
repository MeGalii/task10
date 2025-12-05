import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomAgeBox extends StatelessWidget {
  final String text;
  final int num ;
  const CustomAgeBox({super.key , required this.num , required this.text});

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child:Container(
          padding: EdgeInsetsGeometry.all(10),
          color: Color(0xff24263B),
          child: Column(
            children: [
              Text(text,style: TextStyle(fontSize: 24)),
              Text(num.toString() ,style: TextStyle(fontSize: 19)),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      //borderRadius: BorderRadius.circular(25),
                      child: FloatingActionButton.small(
                        shape: const CircleBorder(),
                        backgroundColor: Color(0xff8B8C9E),
                          child: Text("+", style: TextStyle(fontSize: 24),),
                          onPressed: (){}
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      //borderRadius: BorderRadius.circular(25),
                      child: FloatingActionButton.small(
                          shape: const CircleBorder(),
                          backgroundColor: Color(0xff8B8C9E),
                          child: Text("-", style: TextStyle(fontSize: 24),),
                          onPressed: (){}
                      ),
                    ),
                  )
                ],
              )
            ],
          )
        )
    );
  }
}
