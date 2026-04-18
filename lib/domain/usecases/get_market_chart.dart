import 'package:cryptovision_dashboard/domain/entities/price_point.dart';
import 'package:cryptovision_dashboard/domain/repositories/coin_repository.dart';

class GetMarketChart {
  final CoinRepository repository;

  GetMarketChart(this.repository);

  Future<List<PricePoint>> execute({required String coinId, String days = '7'}) async {
    return await repository.getMarketChart(coinId: coinId, days: days);
  }
}
