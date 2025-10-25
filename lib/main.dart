// En un archivo models/currency_pair.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Vistas/divisas.dart';
import 'package:flutter_application_1/Vistas/detailscreen.dart';
import 'package:flutter_application_1/Vistas/transaccion.dart';
import 'package:flutter_application_1/Vistas/HomeScreen.dart';
//import 'package:flutter_application_1/Vistas/Welcome.dart';




// En un archivo screens/detail_screen.dart


// En el archivo main.dart
void main() {
  runApp(const BankingApp());
}

class BankingApp extends StatelessWidget {
  const BankingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Banco Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
      routes: {
        //'/': (context) => DivisasScreen(),
        '/detail': (context) => const DetailScreen(),
      },
      initialRoute: '/',
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  _MainNavigationScreenState createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  // Usa tus pantallas reales aquí
  final List<Widget> _screens = [
    //const WelcomeScreen(), // Pantalla de bienvenida
    const HomeScreen(), // Tu pantalla de inicio con las tarjetas
    const TransactionsScreen(), // Tu pantalla de transacciones
    DivisasScreen(), // Tu pantalla de divisas que ya tenemos
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              
              _buildNavItem(Icons.home, 'Home', 0),
              _buildNavItem(Icons.swap_horiz, 'Transacciones', 1),
              _buildNavItem(Icons.monetization_on, 'Divisas', 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isActive = index == _currentIndex;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? Colors.blue : Colors.grey[600],
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.blue : Colors.grey[600],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
