import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/scanner_result.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  Color _riskColor(double risk) {
    if (risk > 70) return Colors.red;
    if (risk > 40) return Colors.orange;
    return Colors.green;
  }

  Color _rsiColor(double rsi) {
    if (rsi > 70) return Colors.red;
    if (rsi < 30) return Colors.green;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        title: const Text("Stock Scanner"),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: FutureBuilder<List<ScannerResult>>(
        future: ApiService.scanner(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final list = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final s = list[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// STOCK
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.stock,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          "Price \$${s.price.toStringAsFixed(2)}",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),

                    /// RSI
                    Column(
                      children: [
                        const Text(
                          "RSI",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),

                        Text(
                          s.rsi.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: _rsiColor(s.rsi),
                          ),
                        ),
                      ],
                    ),

                    /// CRASH RISK
                    Column(
                      children: [
                        const Text(
                          "Crash Risk",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),

                        Text(
                          "${s.crashRisk}%",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: _riskColor(s.crashRisk.toDouble()),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
