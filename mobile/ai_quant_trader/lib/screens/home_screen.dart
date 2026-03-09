import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

import '../services/api_service.dart';
import '../models/stock_analysis.dart';

import '../widgets/metric_card.dart';
import '../widgets/price_chart.dart';
import '../widgets/equity_chart.dart';
import '../widgets/crash_indicator.dart';

import 'scanner_screen.dart';
import 'portfolio_screen.dart';
import 'ai_decision_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  StockAnalysis? analysis;

  String ticker = "AAPL";

  int refreshSeconds = 15;

  Timer? timer;

  bool loading = false;

  DateTime? lastUpdated;

  void loadData() async {
    setState(() {
      loading = true;
    });

    try {
      final data = await ApiService.analyzeStock(ticker);

      setState(() {
        analysis = data;
        lastUpdated = DateTime.now();
      });
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() {
      loading = false;
    });
  }

  void startTimer() {
    timer?.cancel();

    timer = Timer.periodic(
      Duration(seconds: refreshSeconds),
      (_) => loadData(),
    );
  }

  @override
  void initState() {
    super.initState();
    loadData();
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Widget card(Widget child) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: Center(
          child: Text(
            "AI Quant Trading",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ),

        iconTheme: const IconThemeData(color: Colors.black),

        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),

      body: analysis == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  if (loading)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: const LinearProgressIndicator(
                          minHeight: 6,
                          backgroundColor: Color(0xFFE9EDF5),
                          color: Color(0xFF4F46E5),
                        ),
                      ),
                    ),
                  const SizedBox(height: 10),

                  /// ACTION BUTTONS
                  SizedBox(
                    height: 90,
                    child: Row(
                      children: [
                        Expanded(
                          child: _actionTile(
                            icon: CupertinoIcons.search,
                            label: "Scanner",
                            color: Colors.blue,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ScannerScreen(),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: _actionTile(
                            icon: CupertinoIcons.chart_pie,
                            label: "Portfolio",
                            color: Colors.green,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const PortfolioScreen(),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: _actionTile(
                            icon: CupertinoIcons.sparkles,
                            label: "AI Decision",
                            color: Colors.deepPurple,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AiDecisionScreen(ticker),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// STOCK SELECTOR
                  card(
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Row(
                          children: [
                            const Icon(
                              CupertinoIcons.chart_bar_alt_fill,
                              color: Colors.green,
                            ),

                            const SizedBox(width: 10),

                            DropdownButton<String>(
                              value: ticker,

                              underline: const SizedBox(),

                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),

                              items: const [
                                DropdownMenuItem(
                                  value: "AAPL",
                                  child: Text("AAPL"),
                                ),

                                DropdownMenuItem(
                                  value: "MSFT",
                                  child: Text("MSFT"),
                                ),

                                DropdownMenuItem(
                                  value: "GOOGL",
                                  child: Text("GOOGL"),
                                ),

                                DropdownMenuItem(
                                  value: "AMZN",
                                  child: Text("AMZN"),
                                ),

                                DropdownMenuItem(
                                  value: "TSLA",
                                  child: Text("TSLA"),
                                ),
                              ],

                              onChanged: (value) {
                                ticker = value!;
                                loadData();
                              },
                            ),
                          ],
                        ),

                        const Text(
                          "LIVE",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  /// LIVE ENGINE
                  sectionTitle("Live Engine"),

                  card(
                    Column(
                      children: [
                        Row(
                          children: [
                            const Icon(
                              CupertinoIcons.timer,
                              color: Colors.grey,
                            ),

                            const SizedBox(width: 10),

                            const Text("Refresh Interval"),

                            Expanded(
                              child: Slider(
                                min: 5,
                                max: 60,
                                divisions: 11,

                                value: refreshSeconds.toDouble(),

                                label: "$refreshSeconds s",
                                thumbColor: Colors.blueAccent,
                                activeColor: Colors.lightBlue,

                                onChanged: (value) {
                                  setState(() {
                                    refreshSeconds = value.toInt();
                                  });

                                  startTimer();
                                },
                              ),
                            ),

                            Text("$refreshSeconds s"),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            ElevatedButton.icon(
                              icon: const Icon(
                                CupertinoIcons.refresh,
                                color: Colors.white,
                              ),

                              label: const Text(
                                "Refresh",
                                style: TextStyle(color: Colors.white),
                              ),

                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                              ),

                              onPressed: loadData,
                            ),

                            const SizedBox(width: 12),

                            const Expanded(
                              child: Text(
                                "Auto updates active",
                                style: TextStyle(
                                  color: Colors.green,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        if (lastUpdated != null)
                          Text(
                            "Last updated: ${DateFormat('d MMM, h:mm a').format(lastUpdated!)}",
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  /// METRICS
                  sectionTitle("Key Metrics"),

                  GridView.count(
                    crossAxisCount: 2,

                    crossAxisSpacing: 12,

                    mainAxisSpacing: 12,

                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

                    children: [
                      MetricCard(
                        "Live Price",
                        analysis!.price.toStringAsFixed(2),
                      ),

                      MetricCard(
                        "Predicted Price",
                        analysis!.predictedPrice.toStringAsFixed(2),
                      ),

                      MetricCard("Signal", analysis!.signal),

                      MetricCard("Sharpe", analysis!.sharpe.toStringAsFixed(2)),
                    ],
                  ),

                  const SizedBox(height: 25),

                  /// CRASH RISK
                  sectionTitle("Crash Risk"),

                  card(CrashIndicator(analysis!.crashRisk)),

                  const SizedBox(height: 30),

                  /// PRICE CHART
                  sectionTitle("Price Chart"),

                  card(PriceChart(analysis!.prices, analysis!.predictedPrice)),

                  const SizedBox(height: 30),

                  /// EQUITY CURVE
                  sectionTitle("Equity Curve"),

                  card(EquityChart(analysis!.equity)),
                ],
              ),
            ),
    );
  }

  Widget _actionTile({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),

            const SizedBox(height: 6),

            Text(
              label,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
