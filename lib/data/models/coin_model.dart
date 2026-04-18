class CoinModel {
  final String id;
  final String symbol;
  final String name;
  final String image;
  final double currentPrice;
  final double marketCap;
  final int marketCapRank;
  final List<double> sparkline7d;

  CoinModel({
    required this.id,
    required this.symbol,
    required this.name,
    required this.image,
    required this.currentPrice,
    required this.marketCap,
    required this.marketCapRank,
    required this.sparkline7d,
  });

  factory CoinModel.fromJson(Map<String, dynamic> json) {
    // Manejo robusto de la sparkline
    final List<dynamic>? sparklineRaw = json['sparkline_in_7d']?['price'];
    final List<double> sparklinePrices = sparklineRaw != null
        ? sparklineRaw.map((e) => (e as num).toDouble()).toList()
        : [];

    return CoinModel(
      id: json['id'] as String,
      symbol: (json['symbol'] as String).toUpperCase(),
      name: json['name'] as String,
      image: json['image'] as String,
      currentPrice: (json['current_price'] as num).toDouble(),
      marketCap: (json['market_cap'] as num).toDouble(),
      marketCapRank: json['market_cap_rank'] as int,
      sparkline7d: sparklinePrices,
    );
  }
}
