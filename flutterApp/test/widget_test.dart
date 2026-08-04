import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/compra/asientos.dart';
import 'package:flutter_application_1/compra/resultados.dart';
import 'package:flutter_application_1/inicio/login.dart';
import 'package:flutter_application_1/inicio/registro.dart';
import 'package:flutter_application_1/models/booking_data.dart';
import 'package:flutter_application_1/pago/confirmacionPago.dart';
import 'package:flutter_application_1/pago/boleto.dart';
import 'package:flutter_application_1/pago/pago.dart';

void main() {
  testWidgets('limita los asientos a la cantidad de pasajeros', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: AsientosPage(passengerCount: 2)),
    );

    ElevatedButton continueButton() =>
        tester.widget(find.byKey(const Key('continue-seats')));

    expect(continueButton().onPressed, isNull);
    await tester.tap(find.byKey(const Key('seat-0-0')));
    await tester.pump();
    expect(find.text('1/2'), findsOneWidget);
    expect(continueButton().onPressed, isNull);

    await tester.tap(find.byKey(const Key('seat-0-1')));
    await tester.pump();
    expect(find.text('2/2'), findsOneWidget);
    expect(continueButton().onPressed, isNotNull);

    await tester.tap(find.byKey(const Key('seat-0-2')));
    await tester.pump();
    expect(find.text('2/2'), findsOneWidget);
    expect(find.text('Solo puedes seleccionar 2 asientos.'), findsOneWidget);
  });

  testWidgets('resultados conserva la búsqueda y ordena por precio', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: BusquedaViajesScreen(
          origin: 'Portoviejo',
          destination: 'Cuenca',
          travelDate: DateTime(2026, 12, 24),
        ),
      ),
    );

    expect(find.text('Portoviejo'), findsOneWidget);
    expect(find.text('Cuenca'), findsOneWidget);
    expect(find.text('24 dic 2026'), findsOneWidget);

    expect(
      find.byKey(const ValueKey('trip-Transportes Esmeraldas')),
      findsOneWidget,
    );

    await tester.tap(find.text('Ordenar precio'));
    await tester.pump();

    expect(find.byKey(const ValueKey('trip-Coactur')), findsOneWidget);

    await tester.tap(find.text('Cooperativa'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Coactur'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('trip-Coactur')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('trip-Transportes Esmeraldas')),
      findsNothing,
    );
  });

  testWidgets('login y registro no generan errores en tamaño móvil', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const MaterialApp(home: RegistroPage()));
    await tester.pump();
    expect(tester.takeException(), isNull);

    final circle = find.byKey(const Key('registration-action-panel'));
    final circlePosition = tester.getTopLeft(circle);
    await tester.dragFrom(const Offset(100, 180), const Offset(0, -250));
    await tester.pump();
    expect(tester.getTopLeft(circle), circlePosition);
  });

  testWidgets('confirmación muestra la reserva y pasajeros reales', (
    tester,
  ) async {
    final booking = BookingData(
      origin: 'Portoviejo',
      destination: 'Cuenca',
      travelDate: DateTime(2026, 9, 18),
      cooperative: 'Coactur',
      cooperativeLogoPath: 'assets/images/coact.png',
      departureTime: '9:45 AM',
      arrivalTime: '7:00 PM',
      pricePerPassenger: 12,
      passengerCount: 2,
      selectedSeats: const [3, 4],
      passengers: const [
        PassengerData(
          name: 'Ana',
          lastName: 'Pérez',
          identification: '1300000001',
        ),
        PassengerData(
          name: 'Luis',
          lastName: 'Mora',
          identification: '1300000002',
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp(home: ConfirmacionPagoPage(booking: booking)),
    );

    expect(find.textContaining('Portoviejo → Cuenca'), findsWidgets);
    expect(find.textContaining('18/09/2026'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('Asientos: 3, 4'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('Asientos: 3, 4'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('LUIS MORA'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('ANA PÉREZ'), findsOneWidget);
    expect(find.text('LUIS MORA'), findsOneWidget);
    expect(find.text('NOMBRE APELLIDO'), findsNothing);
  });

  testWidgets('boleto QR utiliza los datos de la reserva', (tester) async {
    final booking = BookingData(
      origin: 'Quito',
      destination: 'Machala',
      travelDate: DateTime(2026, 10, 5),
      cooperative: 'Reina del Camino',
      cooperativeLogoPath: 'assets/images/reina.png',
      departureTime: '10:30 PM',
      arrivalTime: '8:15 AM',
      pricePerPassenger: 13.50,
      passengerCount: 1,
      selectedSeats: const [7],
      passengers: const [
        PassengerData(
          name: 'María',
          lastName: 'López',
          identification: '1300000003',
        ),
      ],
    );
    await tester.pumpWidget(MaterialApp(home: BoletoPage(booking: booking)));

    expect(find.text('Quito → Machala'), findsOneWidget);
    expect(find.text('05/10/2026'), findsOneWidget);
    expect(find.text('10:30 PM – 8:15 AM'), findsOneWidget);
    expect(find.text('7'), findsOneWidget);
    expect(find.text('María López'), findsOneWidget);
    expect(find.text('\$13.50'), findsOneWidget);
  });

  testWidgets('pago calcula el total y usa billeteras de Ecuador', (
    tester,
  ) async {
    final booking = BookingData(
      origin: 'Quito',
      destination: 'Machala',
      travelDate: DateTime(2026, 10, 5),
      cooperative: 'Reina del Camino',
      cooperativeLogoPath: 'assets/images/reina.png',
      departureTime: '10:30 PM',
      arrivalTime: '8:15 AM',
      pricePerPassenger: 13.50,
      passengerCount: 2,
      selectedSeats: const [7, 8],
    );
    await tester.pumpWidget(MaterialApp(home: PagoPage(booking: booking)));
    await tester.scrollUntilVisible(
      find.text('Billetera digital'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byType(Radio<int>).at(1));
    await tester.pump();
    expect(find.text('DeUna'), findsNothing);
    await tester.ensureVisible(
      find.byKey(const Key('digital-wallet-dropdown')),
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('digital-wallet-dropdown')));
    await tester.pumpAndSettle();
    expect(find.text('DeUna'), findsOneWidget);
    expect(find.text('PeiGo'), findsOneWidget);
    expect(find.text('Kushki'), findsOneWidget);
    await tester.tap(find.text('DeUna'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const Key('pay-button')),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Total: \$27.00'), findsOneWidget);
    await tester.tap(find.byKey(const Key('pay-button')));
    await tester.pumpAndSettle();
    expect(
      find.text('¿Estás seguro de que deseas proceder con el pago de \$27.00?'),
      findsOneWidget,
    );
  });
}
