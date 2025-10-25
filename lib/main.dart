import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Banca Móvil',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFF121212),
        fontFamily: 'Roboto',
      ),
      home: const MainNavigationScreen(),
      debugShowCheckedModeBanner: false,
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

  final List<Widget> _screens = [
    const HomeScreen(),
    const TransactionsScreen(),
    const CurrencyScreen(),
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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  bool _cardActive = true;
  bool _showCVV = false;
  String _cvvNumber = '456';
  int _selectedCardIndex = 0;
  late List<AnimationController> _flipControllers;
  late List<bool> _isCardFlipped;
  bool _isDarkMode = true;

  final List<Map<String, dynamic>> _cards = [
    {
      'number': '0123 9674 6734 5678',
      'holder': 'JUAN PEREZ',
      'expiry': '12/26',
      'color': const [Color(0xFF00FFFF), Color(0xFF0080FF)],
      'type': 'VISA',
      'balance': '₡15.450.00',
      'account': '*****5678',
      'fullAccount': '0123 457 891 445 6789',
      'cvv': '123'
    },
    {
      'number': '0124 5678 9012 3456',
      'holder': 'JUAN PEREZ',
      'expiry': '10/25',
      'color': const [Color(0xFFFF7F50), Color(0xFFFF4500)],
      'type': 'MASTERCARD',
      'balance': '₡8.720.50',
      'account': '*****1234',
      'fullAccount': '0124 567 891 234 5678',
      'cvv': '456'
    },
    {
      'number': '0125 3456 7890 1234',
      'holder': 'JUAN PEREZ',
      'expiry': '08/27',
      'color': const [Color(0xFF9370DB), Color(0xFF8A2BE2)],
      'type': 'VISA SPECIAL',
      'balance': '₡22.150.75',
      'account': '*****9012',
      'fullAccount': '0125 678 912 345 6789',
      'cvv': '789',
      'specialDesign': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    _flipControllers = List.generate(
      _cards.length,
      (index) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 600),
      ),
    );
    _isCardFlipped = List.generate(_cards.length, (index) => false);
  }

  @override
  void dispose() {
    for (var controller in _flipControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _flipCard(int cardIndex) {
    if (_flipControllers[cardIndex].isCompleted) {
      _flipControllers[cardIndex].reverse();
    } else {
      _flipControllers[cardIndex].forward();
    }
    setState(() {
      _isCardFlipped[cardIndex] = !_isCardFlipped[cardIndex];
    });
  }

  void _selectCard(int index) {
    for (int i = 0; i < _flipControllers.length; i++) {
      if (i != index && _isCardFlipped[i]) {
        _flipControllers[i].reverse();
        _isCardFlipped[i] = false;
      }
    }
    
    setState(() {
      _selectedCardIndex = index;
      _cvvNumber = _cards[index]['cvv'];
    });
  }

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  Color _getBackgroundColor() {
    return _isDarkMode ? const Color(0xFF121212) : const Color(0xFFF5F5F5);
  }

  Color _getCardColor() {
    return _isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;
  }

  Color _getTextColor() {
    return _isDarkMode ? Colors.white : Colors.black;
  }

  Color _getSecondaryTextColor() {
    return _isDarkMode ? Colors.grey[400]! : Colors.grey[600]!;
  }

  @override
  Widget build(BuildContext context) {
    final selectedCard = _cards[_selectedCardIndex];
    
    return Scaffold(
      backgroundColor: _getBackgroundColor(),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Mi Banca',
          style: TextStyle(
            color: _getTextColor(),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: _getTextColor(),
            ),
            onPressed: _toggleTheme,
            tooltip: _isDarkMode ? 'Modo claro' : 'Modo oscuro',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBalanceCard(selectedCard),
            const SizedBox(height: 20),
            _buildCardSection(),
            const SizedBox(height: 20),
            _buildCardInfo(selectedCard),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceCard(Map<String, dynamic> card) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: _getCardColor(),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Saldo - ${card['type']}',
              style: TextStyle(
                color: _getSecondaryTextColor(),
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              card['balance'],
              style: TextStyle(
                color: _getTextColor(),
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tus Tarjetas',
              style: TextStyle(
                color: _getTextColor(),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              icon: Icon(
                _isCardFlipped[_selectedCardIndex] ? Icons.flip_to_front : Icons.flip_to_back,
                color: Colors.blue,
              ),
              onPressed: () => _flipCard(_selectedCardIndex),
              tooltip: 'Voltear tarjeta seleccionada',
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 180,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              const SizedBox(width: 8),
              ..._cards.asMap().entries.map((entry) {
                final index = entry.key;
                final card = entry.value;
                final isSelected = index == _selectedCardIndex;
                
                return Row(
                  children: [
                    GestureDetector(
                      onTap: () => _selectCard(index),
                      child: AnimatedBuilder(
                        animation: _flipControllers[index],
                        builder: (context, child) {
                          final angle = _flipControllers[index].value * 3.14159;
                          final transform = Matrix4.identity()
                            ..setEntry(3, 2, 0.001)
                            ..rotateY(angle);
                          
                          return Transform(
                            transform: transform,
                            alignment: Alignment.center,
                            child: _flipControllers[index].value < 0.5
                                ? _buildCreditCardFront(
                                    card: card,
                                    isSelected: isSelected,
                                    cardIndex: index,
                                  )
                                : _buildCreditCardBack(
                                    card: card,
                                    isSelected: isSelected,
                                    cardIndex: index,
                                  ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                );
              }),
              const SizedBox(width: 8),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCreditCardFront({
    required Map<String, dynamic> card,
    required bool isSelected,
    required int cardIndex,
  }) {
    final hasSpecialDesign = card['specialDesign'] == true;
    
    return Container(
      width: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: hasSpecialDesign 
            ? null
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: card['color'] as List<Color>,
              ),
        color: hasSpecialDesign ? const Color(0xFF9370DB) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
          if (isSelected)
            BoxShadow(
              color: (_isDarkMode ? Colors.white : Colors.blue).withOpacity(0.5),
              blurRadius: 15,
              spreadRadius: 2,
            ),
        ],
        border: isSelected
            ? Border.all(
                color: _isDarkMode ? Colors.white : Colors.blue, 
                width: 2
              )
            : null,
      ),
      child: Stack(
        children: [
          if (hasSpecialDesign) 
            Positioned.fill(
              child: CustomPaint(
                painter: _RealisticDesignPainter(),
              ),
            ),
          
          Positioned(
            top: 20,
            left: 20,
            child: Container(
              width: 40,
              height: 30,
              decoration: BoxDecoration(
                color: const Color(0xFFBFB48F),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Center(
                child: Container(
                  width: 25,
                  height: 18,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6DDBC),
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: const Color(0xFF8A7F5E)),
                  ),
                ),
              ),
            ),
          ),
          
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                card['type'],
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          
          Positioned(
            top: 70,
            left: 20,
            right: 20,
            child: Text(
              card['number'],
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                shadows: hasSpecialDesign ? [
                  const Shadow(
                    blurRadius: 10,
                    color: Colors.black,
                  )
                ] : null,
              ),
            ),
          ),
          
          Positioned(
            bottom: 40,
            left: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Titular',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                  ),
                ),
                Text(
                  card['holder'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          
          Positioned(
            bottom: 40,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Expira',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                  ),
                ),
                Text(
                  card['expiry'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          if (isSelected)
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 12,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCreditCardBack({
    required Map<String, dynamic> card,
    required bool isSelected,
    required int cardIndex,
  }) {
    final hasSpecialDesign = card['specialDesign'] == true;
    
    return Container(
      width: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: hasSpecialDesign 
            ? null
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: card['color'] as List<Color>,
              ),
        color: hasSpecialDesign ? const Color(0xFF9370DB) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
          if (isSelected)
            BoxShadow(
              color: (_isDarkMode ? Colors.white : Colors.blue).withOpacity(0.5),
              blurRadius: 15,
              spreadRadius: 2,
            ),
        ],
        border: isSelected
            ? Border.all(
                color: _isDarkMode ? Colors.white : Colors.blue, 
                width: 2
              )
            : null,
      ),
      child: Stack(
        children: [
          if (hasSpecialDesign) 
            Positioned.fill(
              child: CustomPaint(
                painter: _RealisticDesignBackPainter(),
              ),
            ),
          
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Container(
              height: 40,
              color: Colors.black,
            ),
          ),
          
          Positioned(
            top: 80,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'CVV',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    card['cvv'],
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Text(
              'Para su seguridad, mantenga este código en secreto',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 10,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          const Positioned(
            top: 20,
            left: 20,
            child: Icon(
              Icons.credit_card,
              color: Colors.white54,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardInfo(Map<String, dynamic> card) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: _getCardColor(),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Información - ${card['type']}',
              style: TextStyle(
                color: _getTextColor(),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildInfoRow('No de cuenta', card['account']),
            _buildDivider(),
            _buildInfoRow('Cuenta Interbanca', card['fullAccount']),
            _buildDivider(),
            _buildInfoRow('Vigencia', card['expiry']),
            _buildDivider(),
            _buildToggleOption(
              'Apagar Tarjeta',
              _cardActive,
              (value) {
                setState(() {
                  _cardActive = value;
                });
              },
            ),
            _buildDivider(),
            _buildCVVOption(),
            _buildDivider(),
            _buildFlipButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildFlipButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Voltear Tarjeta Seleccionada',
            style: TextStyle(
              color: _getSecondaryTextColor(),
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: Icon(
              _isCardFlipped[_selectedCardIndex] ? Icons.flip_to_front : Icons.flip_to_back,
              color: Colors.blue,
            ),
            onPressed: () => _flipCard(_selectedCardIndex),
          ),
        ],
      ),
    );
  }

  Widget _buildCVVOption() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mostrar CVV',
                style: TextStyle(
                  color: _getSecondaryTextColor(),
                  fontSize: 14,
                ),
              ),
              if (_showCVV) ...[
                const SizedBox(height: 5),
                Text(
                  'CVV: $_cvvNumber',
                  style: TextStyle(
                    color: _getTextColor(),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
          Switch(
            value: _showCVV,
            onChanged: (value) {
              setState(() {
                _showCVV = value;
              });
            },
            activeColor: Colors.blue,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: _getSecondaryTextColor(),
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: _getTextColor(),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleOption(String title, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: _getSecondaryTextColor(),
              fontSize: 14,
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.blue,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: _isDarkMode ? Colors.grey[800] : Colors.grey[300],
      height: 1,
    );
  }
}

class _RealisticDesignPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final centerY = size.height / 2;

    // Colores realistas mejorados
    final skinBase = const Color(0xFFF5D0C9);
    final skinShadow = const Color(0xFFE6B8AF);
    final skinHighLight = const Color(0xFFFFF0F0);
    final veinColor = const Color(0xFFD7A3AB);
    final headColor = const Color(0xFFFFF5F5);
    final headDetail = const Color(0xFFF8C8D8);

    // Pinceles principales
    final mainPaint = Paint()
      ..color = skinBase
      ..style = PaintingStyle.fill;

    final shadowPaint = Paint()
      ..color = skinShadow
      ..style = PaintingStyle.fill;

    final outlinePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final veinPaint = Paint()
      ..color = veinColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    // Dimensiones y posiciones mejoradas
    final shaftWidth = size.width * 0.25;
    final shaftHeight = size.height * 0.5;
    final headRadius = shaftWidth * 0.6;
    final ballsRadius = shaftWidth * 0.7;

    final shaftTop = centerY - shaftHeight / 2;
    final shaftBottom = centerY + shaftHeight / 2;
    final headCenterY = shaftTop - headRadius * 0.4;
    final ballsCenterY = shaftBottom + ballsRadius * 0.5;

    // 1. CUERPO PRINCIPAL con gradiente más realista
    final shaftRect = Rect.fromCenter(
      center: Offset(centerX, centerY),
      width: shaftWidth,
      height: shaftHeight,
    );
    
    final shaftGradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [skinHighLight, skinBase, skinShadow],
    );
    final shaftPaint = Paint()
      ..shader = shaftGradient.createShader(shaftRect)
      ..style = PaintingStyle.fill;

    // Dibujar cuerpo con forma más orgánica
    final shaftPath = Path()
      ..moveTo(centerX - shaftWidth/2, shaftTop)
      ..quadraticBezierTo(
        centerX - shaftWidth/3, shaftTop + shaftHeight * 0.2,
        centerX - shaftWidth/2.5, centerY
      )
      ..quadraticBezierTo(
        centerX - shaftWidth/3, shaftBottom - shaftHeight * 0.2,
        centerX - shaftWidth/2, shaftBottom
      )
      ..quadraticBezierTo(
        centerX, shaftBottom + shaftWidth/4,
        centerX + shaftWidth/2, shaftBottom
      )
      ..quadraticBezierTo(
        centerX + shaftWidth/3, shaftBottom - shaftHeight * 0.2,
        centerX + shaftWidth/2.5, centerY
      )
      ..quadraticBezierTo(
        centerX + shaftWidth/3, shaftTop + shaftHeight * 0.2,
        centerX + shaftWidth/2, shaftTop
      )
      ..close();

    canvas.drawPath(shaftPath, shaftPaint);
    canvas.drawPath(shaftPath, outlinePaint);

    // 2. CABEZA con detalles realistas
    final headGradient = RadialGradient(
      center: const Alignment(0.0, -0.3),
      radius: 0.9,
      colors: [headColor, headDetail],
    );
    final headPaint = Paint()
      ..shader = headGradient.createShader(Rect.fromCircle(
        center: Offset(centerX, headCenterY),
        radius: headRadius,
      ))
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(centerX, headCenterY), headRadius, headPaint);
    canvas.drawCircle(Offset(centerX, headCenterY), headRadius, outlinePaint);

    // Detalle del surco coronal
    final coronaPaint = Paint()
      ..color = headDetail
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawCircle(Offset(centerX, headCenterY), headRadius * 0.85, coronaPaint);

    // 3. TESTÍCULOS con forma y sombras realistas
    final leftBallCenter = Offset(centerX - ballsRadius * 0.8, ballsCenterY);
    final rightBallCenter = Offset(centerX + ballsRadius * 0.8, ballsCenterY);

    final ballsGradient = RadialGradient(
      center: const Alignment(0.2, 0.2),
      radius: 0.8,
      colors: [skinBase, skinShadow],
    );

    final ballPaint = Paint()
      ..shader = ballsGradient.createShader(Rect.fromCircle(
        center: leftBallCenter,
        radius: ballsRadius,
      ))
      ..style = PaintingStyle.fill;

    // Testículo izquierdo
    canvas.drawCircle(leftBallCenter, ballsRadius, ballPaint);
    canvas.drawCircle(leftBallCenter, ballsRadius, outlinePaint);

    // Testículo derecho
    canvas.drawCircle(rightBallCenter, ballsRadius, ballPaint);
    canvas.drawCircle(rightBallCenter, ballsRadius, outlinePaint);

    // 4. VENAS DETALLADAS con trazo más natural
    final veinPath1 = Path()
      ..moveTo(centerX - shaftWidth * 0.3, centerY - shaftHeight * 0.3)
      ..quadraticBezierTo(
        centerX - shaftWidth * 0.2, centerY - shaftHeight * 0.1,
        centerX - shaftWidth * 0.25, centerY + shaftHeight * 0.2
      );

    final veinPath2 = Path()
      ..moveTo(centerX + shaftWidth * 0.3, centerY - shaftHeight * 0.2)
      ..quadraticBezierTo(
        centerX + shaftWidth * 0.25, centerY,
        centerX + shaftWidth * 0.28, centerY + shaftHeight * 0.3
      );

    canvas.drawPath(veinPath1, veinPaint);
    canvas.drawPath(veinPath2, veinPaint);

    // 5. SOMBRAS y HIGHLIGHTS para tridimensionalidad
    final shadowGradient = RadialGradient(
      center: const Alignment(0.0, 0.4),
      radius: 0.6,
      colors: [Colors.transparent, Colors.black.withOpacity(0.3)],
    );

    final shadowPaintFinal = Paint()
      ..shader = shadowGradient.createShader(Rect.fromCircle(
        center: Offset(centerX, ballsCenterY),
        radius: ballsRadius * 1.3,
      ))
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(centerX, ballsCenterY), ballsRadius * 1.1, shadowPaintFinal);

    // Highlight en la parte superior
    final highlightPaint = Paint()
      ..color = skinHighLight.withOpacity(0.4)
      ..style = PaintingStyle.fill;

    final highlightPath = Path()
      ..moveTo(centerX - shaftWidth/3, shaftTop + 10)
      ..quadraticBezierTo(
        centerX, shaftTop + 5,
        centerX + shaftWidth/3, shaftTop + 10
      )
      ..lineTo(centerX + shaftWidth/4, shaftTop + shaftHeight * 0.3)
      ..quadraticBezierTo(centerX, shaftTop + shaftHeight * 0.25, centerX - shaftWidth/4, shaftTop + shaftHeight * 0.3)
      ..close();

    canvas.drawPath(highlightPath, highlightPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RealisticDesignBackPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.fill;

    // Patrón de fondo más sutil
    for (double i = 0; i < size.width; i += 25) {
      for (double j = 0; j < size.height; j += 25) {
        if ((i + j) % 50 == 0) {
          canvas.drawCircle(Offset(i, j), 1, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Transacciones',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: const Center(
        child: Text(
          'Historial de Transacciones',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
          ),
        ),
      ),
    );
  }
}

class CurrencyScreen extends StatelessWidget {
  const CurrencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Divisas',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: const Center(
        child: Text(
          'Conversor de Divisas',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
          ),
        ),
      ),
    );
  }
}