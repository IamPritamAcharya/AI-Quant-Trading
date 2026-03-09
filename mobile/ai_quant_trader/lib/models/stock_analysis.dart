class StockAnalysis {

  final String ticker;
  final double price;
  final double predictedPrice;
  final double crashRisk;
  final String signal;
  final double sharpe;
  final double maxDrawdown;

  final List<double> prices;
  final List<double> equity;

  StockAnalysis({
    required this.ticker,
    required this.price,
    required this.predictedPrice,
    required this.crashRisk,
    required this.signal,
    required this.sharpe,
    required this.maxDrawdown,
    required this.prices,
    required this.equity,
  });

  factory StockAnalysis.fromJson(Map<String,dynamic> json){

    return StockAnalysis(
      ticker: json["ticker"],
      price: json["price"].toDouble(),
      predictedPrice: json["predicted_price"].toDouble(),
      crashRisk: json["crash_risk"].toDouble(),
      signal: json["signal"],
      sharpe: json["sharpe"].toDouble(),
      maxDrawdown: json["max_drawdown"].toDouble(),
      prices: List<double>.from(json["prices"].map((x)=>x.toDouble())),
      equity: List<double>.from(json["equity_curve"].map((x)=>x.toDouble())),
    );
  }
}