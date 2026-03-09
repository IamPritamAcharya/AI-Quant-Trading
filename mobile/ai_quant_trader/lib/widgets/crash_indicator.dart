import 'package:flutter/material.dart';

class CrashIndicator extends StatelessWidget {

  final double risk;

  const CrashIndicator(this.risk,{super.key});

  @override
  Widget build(BuildContext context) {

    Color color;

    if(risk > 60){
      color = Colors.red;
    }else if(risk > 30){
      color = Colors.orange;
    }else{
      color = Colors.green;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text("Crash Risk ${risk.toStringAsFixed(1)}%"),

        const SizedBox(height:8),

        LinearProgressIndicator(
          value: risk / 100,
          color: color,
          backgroundColor: Colors.grey.shade300,
        )
      ],
    );
  }
}