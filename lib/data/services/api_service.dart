import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cryptovision_dashboard/data/models/coin_model.dart';
import 'package:cryptovision_dashboard/data/models/chart_data_model.dart';

class ApiService {
  static const String _baseUrl = 'https://api.coingecko.com/api/v3';

  Future<List<CoinModel>> fetchTopCoins() async {
    const String endpoint = '/coins/markets';
    final Uri url = Uri.parse('$_baseUrl$endpoint').replace(
      queryParameters: {
        'vs_currency': 'usd',
        'order': 'market_cap_desc',
        'per_page': '20',
        'sparkline': 'true',
      },
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => CoinModel.fromJson(json)).toList();
      } else {
        throw Exception('Error al conectar con la API: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Excepción durante la carga de datos: $e');
    }
  }

  Future<ChartDataModel> fetchMarketChart(String id) async {
    final Uri url = Uri.parse('$_baseUrl/coins/$id/market_chart').replace(
      queryParameters: {
        'vs_currency': 'usd',
        'days': '7',
      },
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return ChartDataModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Error al cargar gráfica: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Excepción en fetchMarketChart: $e');
    }
  }
}
