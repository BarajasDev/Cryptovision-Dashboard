import 'package:flutter/material.dart';
import 'package:cryptovision_dashboard/data/models/coin_model.dart';
import 'package:cryptovision_dashboard/data/models/chart_data_model.dart';
import 'package:cryptovision_dashboard/data/services/api_service.dart';

enum CoinStatus { initial, loading, loaded, error }

class CoinProvider with ChangeNotifier {
  final ApiService _apiService;

  CoinProvider(this._apiService);

  List<CoinModel> _coins = [];
  ChartDataModel? _selectedCoinChart;
  CoinStatus _status = CoinStatus.initial;
  CoinStatus _chartStatus = CoinStatus.initial;
  String _errorMessage = '';

  List<CoinModel> get coins => _coins;
  ChartDataModel? get selectedCoinChart => _selectedCoinChart;
  CoinStatus get status => _status;
  CoinStatus get chartStatus => _chartStatus;
  String get errorMessage => _errorMessage;

  Future<void> loadTopCoins() async {
    _status = CoinStatus.loading;
    notifyListeners();

    try {
      _coins = await _apiService.fetchTopCoins();
      _status = CoinStatus.loaded;
    } catch (e) {
      _status = CoinStatus.error;
      _errorMessage = e.toString();
    } finally {
      notifyListeners();
    }
  }

  Future<void> loadCoinChart(String id) async {
    _chartStatus = CoinStatus.loading;
    _selectedCoinChart = null;
    notifyListeners();

    try {
      _selectedCoinChart = await _apiService.fetchMarketChart(id);
      _chartStatus = CoinStatus.loaded;
    } catch (e) {
      _chartStatus = CoinStatus.error;
      _errorMessage = e.toString();
    } finally {
      notifyListeners();
    }
  }
}
