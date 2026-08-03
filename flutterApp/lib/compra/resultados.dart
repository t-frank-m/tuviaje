import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../compra/itinerario.dart';
import '../inicio/ayuda.dart';
import '../inicio/cuenta.dart';

class BusquedaViajesScreen extends StatefulWidget {
  const BusquedaViajesScreen({super.key});

  @override
  State<BusquedaViajesScreen> createState() => _BusquedaViajesScreenState();
}

class _BusquedaViajesScreenState extends State<BusquedaViajesScreen> {
  final int _currentIndex = 1;
  bool mostrarMejoresPrecios = false;
  void _onTabTapped(int index) {
    if (index == _currentIndex) return;

    if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AyudaPage()),
      );
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const CuentaPage()),
      );
    } else if (index == 0) {
      Navigator.popUntil(context, (route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: Stack(
        children: [
          // 1. Contenido desplazable
          SingleChildScrollView(
            child: Column(
              children: [
                // Banner Superior con la imagen local
                _buildHeaderBanner(),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      // Botón Regresar
                      _buildBackButton(context),
                      const SizedBox(height: 20),

                      // Formulario de Selección (Origen / Destino / Fecha)
                      _buildSearchForm(),
                      const SizedBox(height: 20),

                      // Filtros
                      _buildFilterButtons(),
                      const SizedBox(height: 20),

                      if (!mostrarMejoresPrecios) ...[
                        _buildTripCard(
                          context,
                          logoPath: 'assets/images/trans.png',
                          departureTime: '9:45 PM',
                          arrivalTime: '7:00 AM',
                          price: '\$14.00 Incluye IVA',
                        ),
                        _buildTripCard(
                          context,
                          logoPath: 'assets/images/coact.png',
                          departureTime: '9:45 AM',
                          arrivalTime: '7:00 PM',
                          price: '\$12.00 Incluye IVA',
                        ),
                        _buildTripCard(
                          context,
                          logoPath: 'assets/images/reina.png',
                          departureTime: '9:45 PM',
                          arrivalTime: '7:00 AM',
                          price: '\$14.00 Incluye IVA',
                        ),
                      ] else ...[
                        _buildTripCard(
                          context,
                          logoPath: 'assets/images/coact.png',
                          departureTime: '9:45 AM',
                          arrivalTime: '7:00 PM',
                          price: '\$12.00 Incluye IVA',
                        ),
                        _buildTripCard(
                          context,
                          logoPath: 'assets/images/trans.png',
                          departureTime: '9:45 PM',
                          arrivalTime: '7:00 AM',
                          price: '\$14.00 Incluye IVA',
                        ),
                      ],

                      const SizedBox(height: 110),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  // --- HEADER / BANNER CON TU IMAGEN DE ASSET ---
  Widget _buildHeaderBanner() {
    return SizedBox(
      height: 140,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            'assets/images/header.png',
            height: 140,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(height: 140, color: Colors.black.withValues(alpha: 0.3)),
          SvgPicture.asset(
            'assets/images/logo.svg',
            width: 240,
            height: 14,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }

  // --- BOTÓN REGRESAR ---
  Widget _buildBackButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => Navigator.maybePop(context),
      icon: const Icon(Icons.arrow_back, color: Colors.black, size: 18),
      label: const Text(
        'Regresar',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFEBEBEB),
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  // --- FORMULARIO DE BÚSQUEDA ---
  Widget _buildSearchForm() {
    return Column(
      children: [
        Row(
          children: [
            // Origen
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Origen',
                      style: TextStyle(color: Colors.white70, fontSize: 10),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Portoviejo',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.0),
              child: Icon(Icons.swap_horiz, color: Colors.grey),
            ),
            // Destino
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Destino',
                      style: TextStyle(color: Colors.grey, fontSize: 10),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Quito',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            // Fecha de viaje
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Fecha de viaje',
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    Icon(Icons.calendar_month, color: Colors.grey, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Tipo de viaje
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const Text(
                  'Solo ida',
                  style: TextStyle(color: Colors.black, fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // --- BOTONES DE FILTRO ---
  Widget _buildFilterButtons() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.filter_list, color: Colors.black),
          onPressed: () {},
        ),
        Expanded(
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Buscar por cooperativa',
              style: TextStyle(color: Colors.white, fontSize: 11),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                mostrarMejoresPrecios = !mostrarMejoresPrecios;
              });
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade300,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Mejores precios',
              style: TextStyle(color: Colors.black, fontSize: 11),
            ),
          ),
        ),
      ],
    );
  }

  // --- TARJETA DE CADA PASAJE ---
  Widget _buildTripCard(
    BuildContext context, {
    required String logoPath,
    required String departureTime,
    required String arrivalTime,
    required String price,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Logo de la Cooperativa
          SizedBox(
            width: 75,
            height: 50,
            child: Image.asset(
              'assets/images/logo.svg',
              width: 239.64,
              height: 12.0,
              fit: BoxFit.contain,

              errorBuilder: (context, error, stackTrace) => const Image(
                image: AssetImage('assets/images/trans.png'),
                width: 36,
                height: 36,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Tarjeta de detalles
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Horarios de salida y llegada
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildTimeColumn('Hora salida', departureTime),
                      Image.asset(
                        logoPath,
                        width: 36,
                        height: 36,
                        fit: BoxFit.contain,
                      ),
                      _buildTimeColumn('Hora llegada', arrivalTime),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Precio y Botón COMPRAR
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          price,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ItinerarioPage(), // <-- Tu pantalla de itinerario
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 6,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'COMPRAR',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeColumn(String title, String time) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        const SizedBox(height: 2),
        Text(
          time,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
      ],
    );
  }

  // --- BOTTOM BAR FLOTANTE ---
  Widget _buildBottomNavigationBar() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem('assets/images/home-icon.svg', 'Home', 0),
          _buildNavItem('assets/images/reservas-icon.svg', 'Reservas', 1),
          _buildNavItem('assets/images/ayuda.svg', 'Ayuda', 2),
          _buildNavItem('assets/images/cuenta-icon.svg', 'Cuenta', 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(String svgPath, String label, int index) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => _onTabTapped(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            svgPath,
            width: 22,
            height: 22,
            colorFilter: ColorFilter.mode(
              isSelected ? Colors.orange : Colors.black87,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? Colors.orange : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
