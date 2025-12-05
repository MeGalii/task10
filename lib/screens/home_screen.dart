import 'package:first_app/wedgets/castom_app_bar.dart';
import 'package:first_app/wedgets/custom_age_box.dart';
import 'package:first_app/wedgets/custom_box.dart';
import 'package:first_app/wedgets/custom_buttom.dart';
import 'package:first_app/wedgets/height_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CastomAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                CustomBox(tittle: "male", iconData: Icons.male,
                  isActive: isMale,
                  onTap: (){
                  setState(() {
                    isMale=true;
                  });
                  },),
                SizedBox(width: 10,),
                CustomBox(tittle: "female", iconData: Icons.female,
                  isActive: !isMale,
                  onTap: (){
                  setState(() {
                    isMale=false;
                  });
                  },),
              ],
            ),
            SizedBox(height: 10,),
            Container(
              child: HeightCard(),
            ),
            SizedBox(height: 10,),
            Row(
              children: [
                CustomAgeBox(num: 60, text: 'Weight',),
                SizedBox(width: 10,),
                CustomAgeBox(num: 26, text: 'age',),
              ],
            )
          ],
        ),
      ),
      bottomNavigationBar: CustomButtom(),
    );
  }
}
