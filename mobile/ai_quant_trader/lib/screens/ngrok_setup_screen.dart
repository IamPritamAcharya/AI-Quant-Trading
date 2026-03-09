import 'package:flutter/material.dart';
import '../config/app_config.dart';
import 'home_screen.dart';

class NgrokSetupScreen extends StatefulWidget {
  const NgrokSetupScreen({super.key});

  @override
  State<NgrokSetupScreen> createState() => _NgrokSetupScreenState();
}

class _NgrokSetupScreenState extends State<NgrokSetupScreen> {

  final controller = TextEditingController();

  void connect() {

    if (controller.text.isEmpty) return;

    AppConfig.baseUrl = controller.text;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(30),
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              const Text(
                "AI Quant Trader",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  labelText: "Enter Ngrok URL",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: connect,
                child: const Text("Connect"),
              )
            ],
          ),
        ),
      ),
    );
  }
}