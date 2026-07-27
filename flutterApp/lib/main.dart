import 'package:flutter/material.dart';
import 'pago/pago.dart';
import 'compra/resultados.dart';
import 'menu_screen.dart';
import 'compra/itinerario.dart';
import 'compra/asientos.dart';
import 'compra/pasajeros.dart';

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
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const MenuScreen(),
      routes: {
        '/pago': (context) => const PagoPage(),
        '/resultados': (context) => const BusquedaViajesScreen(),
        '/itinerario': (context) => const ItinerarioPage(),
        '/asientos': (context) => const AsientosPage(),
        '/pasajeros': (context) => const PasajerosPage(),
      },
    );
  }
}
