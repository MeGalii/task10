import 'package:flutter/material.dart';

class HeightCard extends StatelessWidget {
  final int height; // قيمة ثابتة لعرضها فقط

  const HeightCard({
    super.key,
    this.height = 150,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF24263B),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: const EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Height",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                height.toString(),
                style: const TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const Text(
                "cm",
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
          Slider(
            value: height.toDouble(),
            min: 80,
            max: 220,
            onChanged: null,
            activeColor: Color(0xffE83D67),
            inactiveColor: Colors.white30,
          ),
        ],
      ),
    );
  }
}