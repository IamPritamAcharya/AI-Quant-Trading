import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import '../models/stock_analysis.dart';
import '../models/scanner_result.dart';

class ApiService {

  static Future<StockAnalysis> analyzeStock(String ticker) async {

    final response = await http.get(
      Uri.parse("${AppConfig.baseUrl}/analyze/$ticker"),
    );

    final data = jsonDecode(response.body);

    return StockAnalysis.fromJson(data);
  }

  static Future<List<ScannerResult>> scanner() async {

    final response = await http.get(
      Uri.parse("${AppConfig.baseUrl}/scanner"),
    );

    List list = jsonDecode(response.body);

    return list.map((e) => ScannerResult.fromJson(e)).toList();
  }

  static Future<Map<String,dynamic>> portfolio() async {

    final response = await http.get(
      Uri.parse("${AppConfig.baseUrl}/portfolio"),
    );

    return jsonDecode(response.body);
  }

  static Future<String> aiDecision(String ticker) async {

    final response = await http.get(
      Uri.parse("${AppConfig.baseUrl}/ai/$ticker"),
    );

    final data = jsonDecode(response.body);

    return data["decision"];
  }
}