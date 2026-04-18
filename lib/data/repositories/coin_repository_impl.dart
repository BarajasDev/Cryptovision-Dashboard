import 'package:cryptovision_dashboard/data/datasources/coin_remote_data_source.dart';
import 'package:cryptovision_dashboard/domain/entities/coin.dart';
import 'package:cryptovision_dashboard/domain/entities/price_point.dart';
import 'package:cryptovision_dashboard/domain/repositories/coin_repository.dart';

class CoinRepositoryImpl implements CoinRepository {
  final CoinRemoteDataSource remoteDataSource;

  CoinRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Coin>> getTopCoins({required String currency}) async {
    return await remoteDataSource.getTopCoins(currency: currency);
  }

  @override
  Future<List<PricePoint>> getMarketChart({required String coinId, required String days}) async {
    return await remoteDataSource.getMarketChart(coinId: coinId, days: days);
  }
}
