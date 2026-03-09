import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../services/api_service.dart';

class AiDecisionScreen extends StatelessWidget {
  final String ticker;

  const AiDecisionScreen(this.ticker, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        title: Text("AI Decision • $ticker"),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: FutureBuilder<String>(
        future: ApiService.aiDecision(ticker),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final markdown = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(16),

            child: Container(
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

              child: Markdown(
                data: markdown,
                padding: const EdgeInsets.all(18),

                styleSheet: MarkdownStyleSheet(
                  h1: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),

                  h2: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),

                  p: const TextStyle(fontSize: 16, height: 1.5),

                  strong: const TextStyle(fontWeight: FontWeight.bold),

                  listBullet: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
