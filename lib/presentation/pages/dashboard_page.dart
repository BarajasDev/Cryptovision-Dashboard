import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cryptovision_dashboard/presentation/providers/coin_provider.dart';
import 'package:cryptovision_dashboard/presentation/widgets/side_menu.dart';
import 'package:cryptovision_dashboard/presentation/widgets/stat_card.dart';
import 'package:cryptovision_dashboard/presentation/widgets/price_chart.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        title: const Text('CRYPTOVISION | DASHBOARD'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
          const CircleAvatar(backgroundColor: Colors.blueAccent, radius: 15),
          const SizedBox(width: 20),
        ],
      ),
      body: Row(
        children: [
          if (MediaQuery.of(context).size.width > 900)
            const SizedBox(width: 260, child: SideMenu()),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Resumen del Mercado',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 24),
                  
                  const _TopSection(),
                  
                  const SizedBox(height: 40),
                  
                  // Fila de Título y Filtros
                  const _AssetHeader(),
                  
                  const SizedBox(height: 16),
                  
                  const _CoinTableSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AssetHeader extends StatelessWidget {
  const _AssetHeader();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;
        
        return Flex(
          direction: isMobile ? Axis.vertical : Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: isMobile ? CrossAxisAlignment.start : CrossAxisAlignment.center,
          children: [
            const Text(
              'Activos Populares',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            if (isMobile) const SizedBox(height: 16),
            const _SearchAndFilters(),
          ],
        );
      },
    );
  }
}

class _SearchAndFilters extends StatelessWidget {
  const _SearchAndFilters();

  @override
  Widget build(BuildContext context) {
    return Consumer<CoinProvider>(
      builder: (context, provider, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Chips de Categoría
            Wrap(
              spacing: 8,
              children: ['All', 'Top 10', 'Stablecoins'].map((cat) {
                final isSelected = provider.selectedCategory == cat;
                return ChoiceChip(
                  label: Text(cat, style: const TextStyle(fontSize: 12)),
                  selected: isSelected,
                  onSelected: (_) => provider.setCategory(cat),
                  selectedColor: Colors.blueAccent.withOpacity(0.2),
                  backgroundColor: const Color(0xFF11151B),
                  labelStyle: TextStyle(color: isSelected ? Colors.blueAccent : Colors.grey),
                );
              }).toList(),
            ),
            const SizedBox(width: 16),
            // Barra de Búsqueda
            SizedBox(
              width: 200,
              height: 40,
              child: TextField(
                onChanged: provider.setSearchQuery,
                style: const TextStyle(fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Buscar...',
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, size: 18, color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xFF11151B),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TopSection extends StatelessWidget {
  const _TopSection();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 1000;
        
        return Flex(
          direction: isWide ? Axis.horizontal : Axis.vertical,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: isWide ? 300 : double.infinity,
              child: const Column(
                children: [
                  StatCard(title: 'Capitalización Total', value: '\$2.45T', change: '+2.4%', isPositive: true),
                  SizedBox(height: 20),
                  StatCard(title: 'Volumen 24h', value: '\$84.2B', change: '-5.1%', isPositive: false),
                ],
              ),
            ),
            const SizedBox(width: 20, height: 20),
            
            Expanded(
              flex: isWide ? 2 : 0,
              child: Container(
                height: 350,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF11151B),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white10),
                ),
                child: Consumer<CoinProvider>(
                  builder: (context, provider, child) {
                    if (provider.chartState == CoinState.loading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    
                    final selectedCoin = provider.coins.isEmpty 
                        ? null 
                        : provider.coins.firstWhere((c) => c.id == provider.selectedCoinId, orElse: () => provider.coins.first);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (selectedCoin != null)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('${selectedCoin.name} (7D)', style: const TextStyle(color: Colors.grey)),
                                  Text(
                                    '\$${selectedCoin.currentPrice.toStringAsFixed(2)}',
                                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              Icon(
                                selectedCoin.priceChangePercentage24h >= 0 ? Icons.trending_up : Icons.trending_down,
                                color: selectedCoin.priceChangePercentage24h >= 0 ? Colors.greenAccent : Colors.redAccent,
                              ),
                            ],
                          ),
                        const Expanded(child: SizedBox(height: 20)),
                        Expanded(
                          flex: 8,
                          child: PriceChart(
                            data: provider.chartData,
                            isPositive: (selectedCoin?.priceChangePercentage24h ?? 0) >= 0,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CoinTableSection extends StatelessWidget {
  const _CoinTableSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF11151B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Consumer<CoinProvider>(
        builder: (context, provider, child) {
          if (provider.state == CoinState.loading) {
            return const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final coinsToDisplay = provider.filteredCoins;

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              showCheckboxColumn: false,
              columnSpacing: 30,
              headingRowColor: MaterialStateProperty.all(Colors.blueAccent.withOpacity(0.05)),
              columns: const [
                DataColumn(label: Text('#')),
                DataColumn(label: Text('Nombre')),
                DataColumn(label: Text('Símbolo')),
                DataColumn(label: Text('Precio')),
                DataColumn(label: Text('Cambio 24h')),
                DataColumn(label: Text('Cap. de Mercado')),
              ],
              rows: coinsToDisplay.map((coin) {
                final isPositive = coin.priceChangePercentage24h >= 0;
                final isSelected = coin.id == provider.selectedCoinId;

                return DataRow(
                  selected: isSelected,
                  onSelectChanged: (_) => provider.selectCoin(coin.id),
                  cells: [
                    DataCell(Text(coin.marketCapRank.toString())),
                    DataCell(Row(
                      children: [
                        Image.network(coin.image, width: 24),
                        const SizedBox(width: 10),
                        Text(coin.name),
                      ],
                    )),
                    DataCell(Text(coin.symbol, style: const TextStyle(color: Colors.grey))),
                    DataCell(Text('\$${coin.currentPrice.toStringAsFixed(2)}')),
                    DataCell(Text(
                      '${isPositive ? '+' : ''}${coin.priceChangePercentage24h.toStringAsFixed(2)}%',
                      style: TextStyle(color: isPositive ? Colors.greenAccent : Colors.redAccent),
                    )),
                    DataCell(Text('\$${(coin.marketCap / 1e9).toStringAsFixed(2)}B')),
                  ],
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}
