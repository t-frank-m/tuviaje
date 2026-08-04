import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

import 'inicio/login.dart';

import 'pago/pago.dart';
import 'compra/resultados.dart';
import 'menu_screen.dart';
import 'compra/itinerario.dart';
import 'compra/asientos.dart';
import 'compra/pasajeros.dart';
import 'compra/id_verificacion_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tu Viaje',
      theme: AppTheme.light,
      home: const LoginPage(),
      routes: {
        '/menu': (context) => const MenuScreen(),
        '/pago': (context) => const PagoPage(),
        '/resultados': (context) => BusquedaViajesScreen(),
        '/itinerario': (context) => const ItinerarioPage(),
        '/asientos': (context) => const AsientosPage(passengerCount: 1),
        '/pasajeros': (context) => const PasajerosPage(),

        '/id_verificacion': (context) => IdVerificacionPage(),
      },
    );
  }
}
