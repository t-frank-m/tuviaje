import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/booking_data.dart';
import '../widgets/app_bottom_navigation.dart';
import 'boleto.dart';

class ConfirmacionPagoPage extends StatelessWidget {
  const ConfirmacionPagoPage({super.key, this.booking});

  final BookingData? booking;

  String _date(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  @override
  Widget build(BuildContext context) {
    final data = booking;
    final seats = data?.selectedSeats.join(', ') ?? 'Sin seleccionar';
    final passengers = data?.passengers ?? const <PassengerData>[];
    final reference = data == null
        ? 'TV-000000'
        : 'TV-${data.travelDate.day}${data.travelDate.month}${data.passengerCount}${data.unitNumber}';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  'assets/images/header.png',
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(height: 120, color: Colors.black38),
                SvgPicture.asset(
                  'assets/images/logo.svg',
                  width: 205,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 28),
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.maybePop(context),
                      icon: const Icon(Icons.arrow_back, size: 18),
                      label: const Text('Regresar'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade200,
                        foregroundColor: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Icon(
                    Icons.check_circle_outline,
                    color: Colors.orange,
                    size: 74,
                  ),
                  const Center(
                    child: Text(
                      'PAGO EXITOSO',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: Text(
                      data == null
                          ? 'Tu reserva ha sido confirmada.'
                          : 'Tu reserva ${data.origin} → ${data.destination} ha sido confirmada.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.black45),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Center(
                    child: Text(
                      'REF. PAGO\n$reference',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _line('Fecha de pago', _date(DateTime.now())),
                  _line(
                    'Ruta',
                    data == null
                        ? 'No disponible'
                        : '${data.origin} → ${data.destination}',
                  ),
                  _line(
                    'Fecha de viaje',
                    data == null ? 'No disponible' : _date(data.travelDate),
                  ),
                  _line('Cooperativa', data?.cooperative ?? 'No disponible'),
                  _line(
                    'Pasajeros',
                    data?.passengerCount.toString() ?? 'No disponible',
                  ),
                  _line(
                    'Total pagado',
                    data == null
                        ? 'No disponible'
                        : '\$${(data.pricePerPassenger * data.passengerCount).toStringAsFixed(2)}',
                    bold: true,
                  ),
                  _line(
                    'Unidad',
                    data?.unitNumber ?? 'No disponible',
                    bold: true,
                  ),
                  _line(
                    'Andén',
                    data?.platformNumber ?? 'No disponible',
                    bold: true,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Asientos: $seats',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (_) => BoletoPage(booking: data),
                        ),
                        child: const Text('Ver boleto'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Center(
                    child: Text(
                      'RESUMEN DE PASAJEROS',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (passengers.isEmpty)
                    const Center(child: Text('Sin información de pasajeros'))
                  else
                    ...passengers.map(
                      (passenger) => ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.person, color: Colors.grey),
                        title: Text(
                          passenger.fullName.toUpperCase(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(passenger.identification),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigationBar(activeIndex: 1),
    );
  }

  Widget _line(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text.rich(
        TextSpan(
          text: '$label: ',
          style: const TextStyle(fontWeight: FontWeight.w600),
          children: [
            TextSpan(
              text: value,
              style: TextStyle(
                fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
