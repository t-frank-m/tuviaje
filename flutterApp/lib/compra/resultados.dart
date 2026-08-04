import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_theme.dart';
import '../widgets/app_bottom_navigation.dart';
import 'itinerario.dart';
import '../models/booking_data.dart';

class BusquedaViajesScreen extends StatefulWidget {
  BusquedaViajesScreen({
    super.key,
    this.origin = 'Portoviejo',
    this.destination = 'Quito',
    DateTime? travelDate,
  }) : travelDate = travelDate ?? DateTime.now();

  final String origin;
  final String destination;
  final DateTime travelDate;

  @override
  State<BusquedaViajesScreen> createState() => _BusquedaViajesScreenState();
}

class _BusquedaViajesScreenState extends State<BusquedaViajesScreen> {
  bool _sortedByPrice = false;
  String? _selectedCooperative;

  final List<_Trip> _trips = const [
    _Trip(
      cooperative: 'Transportes Esmeraldas',
      logoPath: 'assets/images/trans.png',
      departureTime: '9:45 PM',
      arrivalTime: '7:00 AM',
      price: 14,
    ),
    _Trip(
      cooperative: 'Coactur',
      logoPath: 'assets/images/coact.png',
      departureTime: '9:45 AM',
      arrivalTime: '7:00 PM',
      price: 12,
    ),
    _Trip(
      cooperative: 'Reina del Camino',
      logoPath: 'assets/images/reina.png',
      departureTime: '10:30 PM',
      arrivalTime: '8:15 AM',
      price: 13.50,
    ),
  ];

  String get _formattedDate {
    const months = [
      'ene',
      'feb',
      'mar',
      'abr',
      'may',
      'jun',
      'jul',
      'ago',
      'sep',
      'oct',
      'nov',
      'dic',
    ];
    return '${widget.travelDate.day} ${months[widget.travelDate.month - 1]} ${widget.travelDate.year}';
  }

  @override
  Widget build(BuildContext context) {
    final trips = _trips
        .where(
          (trip) =>
              _selectedCooperative == null ||
              trip.cooperative == _selectedCooperative,
        )
        .toList();
    if (_sortedByPrice) trips.sort((a, b) => a.price.compareTo(b.price));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                children: [
                  Align(alignment: Alignment.centerLeft, child: _backButton()),
                  const SizedBox(height: 18),
                  _searchSummary(),
                  const SizedBox(height: 18),
                  _filters(),
                  const SizedBox(height: 18),
                  Text(
                    '${trips.length} viajes disponibles',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...trips.map(_tripCard),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigationBar(activeIndex: 1),
    );
  }

  Widget _header() => Stack(
    alignment: Alignment.center,
    children: [
      Image.asset(
        'assets/images/header.png',
        height: 150,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
      Container(height: 150, color: Colors.black.withValues(alpha: 0.32)),
      SvgPicture.asset(
        'assets/images/logo.svg',
        width: 205,
        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
      ),
    ],
  );

  Widget _backButton() => ElevatedButton.icon(
    onPressed: () => Navigator.maybePop(context),
    icon: const Icon(Icons.arrow_back, size: 18),
    label: const Text('Regresar'),
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFEBEBEB),
      foregroundColor: Colors.black87,
    ),
  );

  Widget _searchSummary() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFE4E4E4)),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(child: _place('Origen', widget.origin, true)),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Icon(Icons.arrow_forward, color: Colors.grey, size: 18),
            ),
            Expanded(child: _place('Destino', widget.destination, false)),
          ],
        ),
        const Divider(height: 24),
        Row(
          children: [
            const Icon(Icons.calendar_month_outlined, size: 18),
            const SizedBox(width: 8),
            Text(
              _formattedDate,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            const Text('Solo ida', style: TextStyle(color: Colors.black54)),
          ],
        ),
      ],
    ),
  );

  Widget _place(String label, String value, bool primary) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54)),
      const SizedBox(height: 3),
      Text(
        value,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: primary ? AppColors.orange : Colors.black87,
        ),
      ),
    ],
  );

  Widget _filters() => Row(
    children: [
      Expanded(
        child: OutlinedButton.icon(
          onPressed: _chooseCooperative,
          icon: const Icon(Icons.directions_bus_outlined, size: 18),
          label: Text(_selectedCooperative ?? 'Cooperativa'),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: ElevatedButton.icon(
          onPressed: () => setState(() => _sortedByPrice = !_sortedByPrice),
          icon: Icon(_sortedByPrice ? Icons.check : Icons.swap_vert, size: 18),
          label: Text(_sortedByPrice ? 'Menor precio' : 'Ordenar precio'),
          style: ElevatedButton.styleFrom(
            backgroundColor: _sortedByPrice ? AppColors.orange : Colors.white,
            foregroundColor: _sortedByPrice ? Colors.white : Colors.black87,
            side: const BorderSide(color: Color(0xFFD8D8D8)),
          ),
        ),
      ),
    ],
  );

  Future<void> _chooseCooperative() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          ListTile(
            leading: const Icon(Icons.apps, color: Colors.orange),
            title: const Text('Todas las cooperativas'),
            trailing: _selectedCooperative == null
                ? const Icon(Icons.check, color: Colors.orange)
                : null,
            onTap: () => Navigator.pop(context, '__all__'),
          ),
          ..._trips.map(
            (trip) => ListTile(
              leading: Image.asset(
                trip.logoPath,
                width: 50,
                height: 34,
                fit: BoxFit.contain,
              ),
              title: Text(trip.cooperative),
              trailing: _selectedCooperative == trip.cooperative
                  ? const Icon(Icons.check, color: Colors.orange)
                  : null,
              onTap: () => Navigator.pop(context, trip.cooperative),
            ),
          ),
        ],
      ),
    );
    if (selected == null || !mounted) return;
    setState(() {
      _selectedCooperative = selected == '__all__' ? null : selected;
    });
  }

  Widget _tripCard(_Trip trip) => Container(
    key: ValueKey('trip-${trip.cooperative}'),
    margin: const EdgeInsets.only(bottom: 14),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: [
        SizedBox(
          width: 72,
          child: Column(
            children: [
              Image.asset(
                trip.logoPath,
                height: 44,
                width: 68,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 5),
              Text(
                trip.cooperative,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 9, color: Colors.black54),
              ),
            ],
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: _time('Salida', trip.departureTime)),
                  const Icon(Icons.arrow_forward, size: 16, color: Colors.grey),
                  Expanded(
                    child: _time('Llegada', trip.arrivalTime, right: true),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Text(
                    '\$${trip.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    '  Incluye IVA',
                    style: TextStyle(fontSize: 9, color: Colors.black54),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ItinerarioPage(
                          booking: BookingData(
                            origin: widget.origin,
                            destination: widget.destination,
                            travelDate: widget.travelDate,
                            cooperative: trip.cooperative,
                            cooperativeLogoPath: trip.logoPath,
                            departureTime: trip.departureTime,
                            arrivalTime: trip.arrivalTime,
                            pricePerPassenger: trip.price,
                          ),
                          cooperative: trip.cooperative,
                          cooperativeLogoPath: trip.logoPath,
                        ),
                      ),
                    ),
                    child: const Text('Comprar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _time(String label, String value, {bool right = false}) => Column(
    crossAxisAlignment: right
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 10, color: Colors.black45)),
      Text(
        value,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),
    ],
  );
}

class _Trip {
  const _Trip({
    required this.cooperative,
    required this.logoPath,
    required this.departureTime,
    required this.arrivalTime,
    required this.price,
  });
  final String cooperative;
  final String logoPath;
  final String departureTime;
  final String arrivalTime;
  final double price;
}
