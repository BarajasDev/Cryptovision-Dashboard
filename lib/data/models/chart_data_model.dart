class ChartDataModel {
  final List<PricePoint> prices;

  ChartDataModel({required this.prices});

  factory ChartDataModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> pricesRaw = json['prices'] as List<dynamic>;
    final List<PricePoint> pricePoints = pricesRaw.map((e) {
      return PricePoint(
        timestamp: (e[0] as num).toInt(),
        price: (e[1] as num).toDouble(),
      );
    }).toList();

    return ChartDataModel(prices: pricePoints);
  }
}

class PricePoint {
  final int timestamp;
  final double price;

  PricePoint({required this.timestamp, required this.price});
}
