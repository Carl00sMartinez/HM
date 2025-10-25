
import 'package:flutter/material.dart';

// --- Colores y Estilos Basados en Capital One ---
// El color principal (un azul oscuro, contrastante)
const Color primaryBlue = Color(0xFF006DFF);
// Un color de fondo muy claro (casi blanco)
const Color backgroundColor = Color(0xFFF7F9FB);

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  // Función de navegación de ejemplo (simula ir a la pantalla de login/registro)
  void _navigateToNextScreen(BuildContext context, String action) {
    // En una app real, aquí usarías Navigator.pushNamed('/login') o similar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Acción: $action (Navegando a la pantalla de credenciales)'),
        backgroundColor: primaryBlue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Usamos el color de fondo personalizado
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        // Centra el contenido en el centro de la pantalla
        child: Center(
          // Padding para los bordes y SingleChildScrollView si la pantalla es pequeña
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // 1. Logo o Icono Principal
                Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.only(bottom: 50.0),
                  child: Icon(
                    Icons.account_balance, // Icono de ejemplo
                    size: 80.0,
                    color: primaryBlue,
                  ),
                ),
                
                // 2. Título de Bienvenida
                const Text(
                  '¡Bienvenido a tu Banco Móvil!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                
                // 3. Subtítulo o Mensaje
                const Text(
                  'Gestiona tus finanzas de forma segura, rápida y sin comisiones.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 60),
                
                // 4. Botón Principal: Iniciar Sesión (Alto Contraste)
                ElevatedButton(
                  onPressed: () => _navigateToNextScreen(context, 'Iniciar Sesión'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue, // Color principal de Capital One
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Iniciar Sesión',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                
                // 5. Botón Secundario: Crear Cuenta (Diseño Outlined/Texto)
                OutlinedButton(
                  onPressed: () => _navigateToNextScreen(context, 'Crear Cuenta'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primaryBlue, // Mismo color para el texto y borde
                    side: const BorderSide(color: primaryBlue, width: 2),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Crear Cuenta',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                
                // 6. Enlace de Ayuda o Recuperación
                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Abriendo Centro de Ayuda...')),
                    );
                  },
                  child: const Text(
                    '¿Necesitas ayuda para iniciar sesión?',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}