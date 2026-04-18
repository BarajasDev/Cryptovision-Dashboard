import 'package:cryptovision_dashboard/domain/entities/coin.dart';
import 'package:cryptovision_dashboard/domain/repositories/coin_repository.dart';

class GetTopCoins {
  final CoinRepository repository;

  GetTopCoins(this.repository);

  Future<List<Coin>> execute({String currency = 'usd'}) async {
    return await repository.getTopCoins(currency: currency);
  }
}
