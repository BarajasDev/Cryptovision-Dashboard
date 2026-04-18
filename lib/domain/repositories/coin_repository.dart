import 'package:cryptovision_dashboard/domain/entities/coin.dart';
import 'package:cryptovision_dashboard/domain/entities/price_point.dart';

abstract class CoinRepository {
  Future<List<Coin>> getTopCoins({required String currency});
  Future<List<PricePoint>> getMarketChart({required String coinId, required String days});
}
