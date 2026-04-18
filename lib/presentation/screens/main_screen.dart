import 'package:flutter/material.dart';
import 'package:cryptovision_dashboard/presentation/screens/home_screen.dart';
import 'package:cryptovision_dashboard/data/models/coin_model.dart';
import 'package:cryptovision_dashboard/presentation/screens/coin_detail_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  CoinModel? _selectedCoin;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      _selectedCoin = null; // Reset detail view when switching main tabs
    });
    Navigator.pop(context); // Close drawer
  }

  void _onCoinSelected(CoinModel coin) {
    setState(() {
      _selectedCoin = coin;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget content;
    String title = 'CRYPTOVISION | DASHBOARD';

    if (_selectedCoin != null) {
      content = CoinDetailScreen(
        coin: _selectedCoin!,
        onBack: () => setState(() => _selectedCoin = null),
      );
      title = 'DETALLE: ${_selectedCoin!.name.toUpperCase()}';
    } else {
      switch (_selectedIndex) {
        case 0:
          content = HomeScreen(onCoinSelected: _onCoinSelected);
          title = 'MERCADOS CRIPTO';
          break;
        case 1:
          content = const Center(child: Text('Portafolio (Próximamente)'));
          title = 'MI PORTAFOLIO';
          break;
        case 2:
          content = const Center(child: Text('Configuración (Próximamente)'));
          title = 'CONFIGURACIÓN';
          break;
        default:
          content = HomeScreen(onCoinSelected: _onCoinSelected);
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
        centerTitle: true,
        backgroundColor: const Color(0xFF0A0E12),
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.white10, height: 1),
        ),
      ),
      drawer: NavigationDrawer(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        backgroundColor: const Color(0xFF11151B),
        indicatorColor: Colors.blueAccent.withOpacity(0.2),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 32, 16, 10),
            child: Text(
              'CRYPTOVISION',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
            ),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.show_chart_outlined),
            selectedIcon: Icon(Icons.show_chart, color: Colors.blueAccent),
            label: Text('Mercados'),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: Icon(Icons.account_balance_wallet, color: Colors.blueAccent),
            label: Text('Portafolio'),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(28, 16, 28, 10),
            child: Divider(color: Colors.white10),
          ),
          const NavigationDrawerDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings, color: Colors.blueAccent),
            label: Text('Configuración'),
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: content,
      ),
    );
  }
}
