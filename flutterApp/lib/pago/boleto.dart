import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/booking_data.dart';

class BoletoPage extends StatelessWidget {
  const BoletoPage({super.key, this.booking});
  final BookingData? booking;

  String _date(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  @override
  Widget build(BuildContext context) {
    final passengers =
        booking?.passengers.map((passenger) => passenger.fullName).join(', ') ??
        'No disponible';
    return Dialog.fullscreen(
      backgroundColor: Colors.black,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
              child: Row(
                children: [
                  const SizedBox(width: 40),
                  Expanded(
                    child: SvgPicture.asset(
                      'assets/images/logo.svg',
                      height: 18,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.white),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        if (booking != null)
                          Image.asset(
                            booking!.cooperativeLogoPath,
                            height: 42,
                            width: 90,
                            fit: BoxFit.contain,
                          ),
                        const SizedBox(height: 8),
                        Text(
                          booking?.cooperative ?? 'Cooperativa',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Icon(Icons.qr_code_2, size: 180),
                        const SizedBox(height: 14),
                        _row(
                          'Ruta',
                          booking == null
                              ? 'No disponible'
                              : '${booking!.origin} → ${booking!.destination}',
                        ),
                        _row(
                          'Fecha de viaje',
                          booking == null
                              ? 'No disponible'
                              : _date(booking!.travelDate),
                        ),
                        _row(
                          'Horario',
                          booking == null
                              ? 'No disponible'
                              : '${booking!.departureTime} – ${booking!.arrivalTime}',
                        ),
                        _row('Unidad', booking?.unitNumber ?? 'No disponible'),
                        _row(
                          'Andén',
                          booking?.platformNumber ?? 'No disponible',
                        ),
                        _row(
                          'Asientos',
                          booking?.selectedSeats.join(', ') ?? 'No disponible',
                        ),
                        _row('Pasajeros', passengers),
                        _row(
                          'Total',
                          booking == null
                              ? 'No disponible'
                              : '\$${(booking!.pricePerPassenger * booking!.passengerCount).toStringAsFixed(2)}',
                          bold: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 22),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Descarga iniciada...')),
                  ),
                  icon: const Icon(Icons.download),
                  label: const Text('Descargar boleto'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 104,
            child: Text(
              label,
              style: const TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 11,
                fontWeight: bold ? FontWeight.bold : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
