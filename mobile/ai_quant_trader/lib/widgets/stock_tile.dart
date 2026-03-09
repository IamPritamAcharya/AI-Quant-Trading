import 'package:flutter/material.dart';
import '../models/scanner_result.dart';

class StockTile extends StatelessWidget {

  final ScannerResult stock;

  const StockTile(this.stock, {super.key});

  @override
  Widget build(BuildContext context) {

    return Card(
      child: ListTile(

        title: Text(stock.stock),

        subtitle: Text("RSI: ${stock.rsi.toStringAsFixed(1)}"),

        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              stock.price.toStringAsFixed(2),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            Text("Crash ${stock.crashRisk}%"),
          ],
        ),
      ),
    );
  }
}