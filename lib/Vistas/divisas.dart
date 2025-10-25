import 'package:flutter/material.dart';

import '/../Models/CurrencyPair.dart';
import '/../Widgets/CurrencyCard.dart';


// En un archivo screens/divisas_screen.dart
class DivisasScreen extends StatelessWidget {
  DivisasScreen({super.key});

  final List<CurrencyPair> currencyData =  [
    CurrencyPair(
      pairName: 'MXN/USD',
      risk: 'Bajo',
      riskColor: Colors.blue,
      recommendation: 'Alto',
      recommendationColor: Colors.orange,
      buttonText: 'Comprar',
      buttonColor: Colors.red,
    ),
    CurrencyPair(
      pairName: 'EUR/MXN',
      risk: 'Alto',
      riskColor: Colors.red,
      recommendation: 'Medio',
      recommendationColor: Colors.orange,
      buttonText: 'Vender',
      buttonColor: Colors.red,
    ),
    CurrencyPair(
      pairName: 'USD/CAD',
      risk: 'Alto',
      riskColor: Colors.red,
      recommendation: 'Mantener',
      recommendationColor: Colors.grey,
      buttonText: 'Mantener',
      buttonColor: Colors.blue,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade800,
        title: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 8),
            const Text('Mi Banco', style: TextStyle(color: Colors.white)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: Colors.blue.shade800,
        unselectedItemColor: Colors.grey.shade400,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.sync_alt), label: 'Transacciones'),
          BottomNavigationBarItem(icon: Icon(Icons.currency_bitcoin), label: 'Divisas'),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: currencyData.length,
        itemBuilder: (context, index) {
          return CurrencyCard(data: currencyData[index]);
        },
      ),
    );
  }
}




