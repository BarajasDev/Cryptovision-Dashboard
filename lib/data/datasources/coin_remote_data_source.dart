import 'package:cryptovision_dashboard/core/network/api_client.dart';
import 'package:cryptovision_dashboard/data/models/coin_model.dart';
import 'package:cryptovision_dashboard/data/models/price_point_model.dart';

abstract class CoinRemoteDataSource {
  Future<List<CoinModel>> getTopCoins({required String currency});
  Future<List<PricePointModel>> getMarketChart({required String coinId, required String days});
}

class CoinRemoteDataSourceImpl implements CoinRemoteDataSource {
  final ApiClient apiClient;

  CoinRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<CoinModel>> getTopCoins({required String currency}) async {
    final params = {
      'vs_currency': currency,
      'order': 'market_cap_desc',
      'per_page': '100',
      'page': '1',
      'sparkline': 'false',
    };

    final List<dynamic> response = await apiClient.get('/coins/markets', params: params);
    
    return response.map((json) => CoinModel.fromJson(json)).toList();
  }

  @override
  Future<List<PricePointModel>> getMarketChart({required String coinId, required String days}) async {
    final params = {
      'vs_currency': 'usd',
      'days': days,
    };

    final Map<String, dynamic> response = await apiClient.get('/coins/$coinId/market_chart', params: params);
    final List<dynamic> prices = response['prices'];
    
    return prices.map((raw) => PricePointModel.fromRawList(raw)).toList();
  }
}
