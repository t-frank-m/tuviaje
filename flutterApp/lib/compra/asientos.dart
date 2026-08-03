import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../compra/pasajeros.dart'; // Ajusta según la pantalla de destino para "Continuar"
import '../inicio/ayuda.dart';
import '../inicio/cuenta.dart';

enum EstadoAsiento { disponible, seleccionado, reservado }

class AsientosPage extends StatefulWidget {
  const AsientosPage({super.key});

  @override
  State<AsientosPage> createState() => _AsientosPageState();
}

class _AsientosPageState extends State<AsientosPage> {
  final int _currentIndex = 1;

  final List<List<int>> _mapaAsientos = [
    [0, 1, 0, 0, 2, 0, 0], // Fila D
    [0, 0, 0, 1, 0, 0, 0], // Fila C
    [0, 0, 0, 0, 2, 0, 0], // Fila B
    [0, 2, 0, 0, 2, 0, 0], // Fila A
  ];

  int get _asientosSeleccionadosCount {
    int total = 0;
    for (var fila in _mapaAsientos) {
      for (var estado in fila) {
        if (estado == 1) total++;
      }
    }
    return total;
  }

  void _toggleAsiento(int fila, int columna) {
    if (_mapaAsientos[fila][columna] == 2) {
      return; // Si está reservado no hace nada
    }

    setState(() {
      if (_mapaAsientos[fila][columna] == 1) {
        _mapaAsientos[fila][columna] = 0; // Desseleccionar
      } else {
        _mapaAsientos[fila][columna] = 1; // Seleccionar
      }
    });
  }

  Color _getColorAsiento(int estado) {
    switch (estado) {
      case 1:
        return Colors.orange; // Tu asiento
      case 2:
        return const Color(0xFFC05800); // Reservado
      case 0:
      default:
        return Colors.grey.shade300; // Disponible
    }
  }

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
    final etiquetasFilas = ['D', 'C', 'B', 'A'];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header con la imagen de fondo y el logo SVG de "TU VIAJE!"
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    'assets/images/header.png',
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  SvgPicture.asset(
                    'assets/images/logo.svg',
                    width: 239.64,
                    height: 12.0,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Botón "Regresar"
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.maybePop(context),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                    size: 18,
                  ),
                  label: const Text(
                    'Regresar',
                    style: TextStyle(color: Colors.black),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade200,
                    elevation: 0,
                    shape: const StadiumBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Tarjeta principal con el itinerario y la grilla de asientos
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Horarios de salida y llegada
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text(
                                'Hora de salida',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '9:45 PM',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                'Hora de llegada',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '7:45 AM',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Línea punteada divisora
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final boxWidth = constraints.constrainWidth();
                          const dashWidth = 4.0;
                          const dashHeight = 1.0;
                          final dashCount = (boxWidth / (2 * dashWidth))
                              .floor();
                          return Flex(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            direction: Axis.horizontal,
                            children: List.generate(dashCount, (_) {
                              return const SizedBox(
                                width: dashWidth,
                                height: dashHeight,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(color: Colors.grey),
                                ),
                              );
                            }),
                          );
                        },
                      ),
                      const SizedBox(height: 16),

                      // Ruta: Origen y Destino con conector vertical
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              const Icon(
                                Icons.radio_button_checked,
                                color: Colors.orange,
                                size: 16,
                              ),
                              Container(
                                width: 2,
                                height: 32,
                                color: Colors.grey.shade400,
                              ),
                              const Icon(
                                Icons.radio_button_unchecked,
                                color: Colors.grey,
                                size: 16,
                              ),
                            ],
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Origen',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    Text(
                                      'Terminal Terrestre de\nPortoviejo',
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Destino',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    Text(
                                      'Terminal Terrestre de\nQuito Sur - Quitumbe',
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Título: Selecciona tus asientos
                      const Text(
                        'Selecciona tus asientos',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Layout del Bus y Leyendas
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Mapa / Grilla de Asientos
                          Expanded(
                            flex: 3,
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade200),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  // Volante / Cabina del conductor
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.airline_seat_recline_extra,
                                        color: Colors.orange.shade300,
                                        size: 20,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),

                                  // Filas D, C, Pasillo, B, A
                                  for (int i = 0; i < 4; i++) ...[
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 16,
                                          child: Text(
                                            etiquetasFilas[i],
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: List.generate(
                                              _mapaAsientos[i].length,
                                              (col) => GestureDetector(
                                                onTap: () =>
                                                    _toggleAsiento(i, col),
                                                child: Container(
                                                  margin:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 2,
                                                        vertical: 3,
                                                      ),
                                                  width: 14,
                                                  height: 14,
                                                  decoration: BoxDecoration(
                                                    color: _getColorAsiento(
                                                      _mapaAsientos[i][col],
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          4,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Dejar un espacio tipo pasillo entre la fila C (índice 1) y B (índice 2)
                                    if (i == 1) const SizedBox(height: 12),
                                  ],
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Leyenda de Estados
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 12),
                                _buildIndicadorEstado(
                                  Colors.grey.shade300,
                                  'disponible',
                                ),
                                const SizedBox(height: 12),
                                _buildIndicadorEstado(
                                  Colors.orange,
                                  'tu asiento',
                                ),
                                const SizedBox(height: 12),
                                _buildIndicadorEstado(
                                  const Color(0xFFC05800),
                                  'reservado',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Contador de Pasajeros y Botón "Continuar"
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Pasajeros',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      '$_asientosSeleccionadosCount',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    const Icon(Icons.person, size: 16),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const PasajerosPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: const Text(
                              'Continuar',
                              style: TextStyle(
                                color: Colors.white,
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
              const SizedBox(height: 24),

              // Pie con "Operado por:"
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Operado por:',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Image.asset(
                      'assets/images/cooperativa_logo.png',
                      height: 28,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Text(
                          'Trans. Esmeraldas',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildIndicadorEstado(Color color, String etiqueta) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          etiqueta,
          style: const TextStyle(fontSize: 10, color: Colors.black87),
        ),
      ],
    );
  }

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
