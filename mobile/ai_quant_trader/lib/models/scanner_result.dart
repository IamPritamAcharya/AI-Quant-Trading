class ScannerResult {

  final String stock;
  final double price;
  final double rsi;
  final double crashRisk;

  ScannerResult({
    required this.stock,
    required this.price,
    required this.rsi,
    required this.crashRisk,
  });

  factory ScannerResult.fromJson(Map<String, dynamic> json) {

    return ScannerResult(
      stock: json["stock"],
      price: json["price"].toDouble(),
      rsi: json["rsi"].toDouble(),
      crashRisk: json["crash_risk"].toDouble(),
    );
  }
}