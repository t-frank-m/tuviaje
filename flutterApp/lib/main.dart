import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'inicio/login.dart';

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
      theme: ThemeData(
        primarySwatch: Colors.orange,
        textTheme: GoogleFonts.archivoTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
      home: const LoginPage(),
    );
  }
}
