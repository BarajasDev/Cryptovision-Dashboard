import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:cryptovision_dashboard/data/models/coin_model.dart';
import 'package:cryptovision_dashboard/presentation/providers/coin_provider.dart';
import 'package:intl/intl.dart';

class CoinDetailScreen extends StatefulWidget {
  final CoinModel coin;
  final VoidCallback onBack;

  const CoinDetailScreen({super.key, required this.coin, required this.onBack});

  @override
  State<CoinDetailScreen> createState() => _CoinDetailScreenState();
}

class _CoinDetailScreenState extends State<CoinDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CoinProvider>().loadCoinChart(widget.coin.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Botón de Volver y Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.blueAccent),
                onPressed: widget.onBack,
              ),
              const SizedBox(width: 8),
              Image.network(widget.coin.image, width: 48),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currencyFormat.format(widget.coin.currentPrice),
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    widget.coin.symbol.toUpperCase(),
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
        
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Historial de Precios (7 Días)',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                
                // Gráfica fl_chart
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.only(top: 20, right: 20, bottom: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF11151B),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Consumer<CoinProvider>(
                      builder: (context, provider, child) {
                        if (provider.chartStatus == CoinStatus.loading) {
                          return const Center(child: CircularProgressIndicator());
                        }

                        if (provider.chartStatus == CoinStatus.error) {
                          return Center(child: Text('Error: ${provider.errorMessage}'));
                        }

                        if (provider.selectedCoinChart == null) {
                          return const SizedBox.shrink();
                        }

                        final prices = provider.selectedCoinChart!.prices;
                        final isPositive = widget.coin.sparkline7d.isNotEmpty && 
                                           widget.coin.sparkline7d.last >= widget.coin.sparkline7d.first;

                        return LineChart(
                          LineChartData(
                            gridData: FlGridData(
                              show: true,
                              drawVerticalLine: false,
                              getDrawingHorizontalLine: (value) => FlLine(
                                color: Colors.white10,
                                strokeWidth: 1,
                              ),
                            ),
                            titlesData: FlTitlesData(
                              rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 60,
                                  getTitlesWidget: (value, meta) {
                                    return Text(
                                      '\$${value.toStringAsFixed(0)}',
                                      style: const TextStyle(color: Colors.grey, fontSize: 10),
                                    );
                                  },
                                ),
                              ),
                              bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            ),
                            borderData: FlBorderData(show: false),
                            lineBarsData: [
                              LineChartBarData(
                                spots: prices.asMap().entries.map((e) {
                                  return FlSpot(e.key.toDouble(), e.value.price);
                                }).toList(),
                                isCurved: true,
                                color: isPositive ? Colors.greenAccent : Colors.redAccent,
                                barWidth: 3,
                                dotData: FlDotData(show: false),
                                belowBarData: BarAreaData(
                                  show: true,
                                  color: (isPositive ? Colors.greenAccent : Colors.redAccent).withOpacity(0.1),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                
                // Placeholder para Agentes de IA
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.psychology, color: Colors.blueAccent),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'AI Insight: Los agentes de IA analizarán estos patrones en la siguiente fase para generar predicciones.',
                          style: TextStyle(color: Colors.blueAccent, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
