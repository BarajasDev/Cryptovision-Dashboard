import 'package:flutter/material.dart';
import 'package:cryptovision_dashboard/data/models/coin_model.dart';
import 'package:provider/provider.dart';
import 'package:cryptovision_dashboard/presentation/providers/coin_provider.dart';
import 'package:cryptovision_dashboard/presentation/widgets/sparkline_widget.dart';
import 'package:cryptovision_dashboard/presentation/screens/coin_detail_screen.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  final Function(CoinModel) onCoinSelected;

  const HomeScreen({super.key, required this.onCoinSelected});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CoinProvider>().loadTopCoins();
    });
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    return Consumer<CoinProvider>(
      builder: (context, provider, child) {
        if (provider.status == CoinStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.status == CoinStatus.error) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 60, color: Colors.redAccent),
                const SizedBox(height: 16),
                Text('Error: ${provider.errorMessage}'),
                TextButton(
                  onPressed: () => provider.loadTopCoins(),
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: provider.coins.length,
          itemBuilder: (context, index) {
            final coin = provider.coins[index];
            
            final bool isPositive = coin.sparkline7d.isNotEmpty && 
                coin.sparkline7d.last >= coin.sparkline7d.first;
            final Color trendColor = isPositive ? Colors.greenAccent : Colors.redAccent;

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              color: const Color(0xFF11151B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: Colors.white10),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 30,
                      child: Text(
                        '#${coin.marketCapRank}', 
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Image.network(coin.image, width: 32),
                  ],
                ),
                title: Text(coin.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(coin.symbol, style: const TextStyle(color: Colors.grey)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (coin.sparkline7d.isNotEmpty)
                      SparklineWidget(
                        data: coin.sparkline7d,
                        color: trendColor,
                      ),
                    const SizedBox(width: 20),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          currencyFormat.format(coin.currentPrice),
                          style: TextStyle(
                            fontSize: 16, 
                            fontWeight: FontWeight.bold,
                            color: trendColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'MC: \$${(coin.marketCap / 1e9).toStringAsFixed(1)}B',
                          style: const TextStyle(color: Colors.grey, fontSize: 10),
                        ),
                      ],
                    ),
                  ],
                ),
                onTap: () => widget.onCoinSelected(coin),
              ),
            );
          },
        );
      },
    );
  }
}
