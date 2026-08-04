class PassengerData {
  const PassengerData({
    required this.name,
    required this.lastName,
    required this.identification,
    this.email = '',
  });

  final String name;
  final String lastName;
  final String identification;
  final String email;

  String get fullName => '$name $lastName'.trim();
}

class BookingData {
  const BookingData({
    required this.origin,
    required this.destination,
    required this.travelDate,
    required this.cooperative,
    required this.cooperativeLogoPath,
    required this.departureTime,
    required this.arrivalTime,
    required this.pricePerPassenger,
    this.passengerCount = 1,
    this.selectedSeats = const [],
    this.passengers = const [],
    this.unitNumber = '27',
    this.platformNumber = '8',
  });

  final String origin;
  final String destination;
  final DateTime travelDate;
  final String cooperative;
  final String cooperativeLogoPath;
  final String departureTime;
  final String arrivalTime;
  final double pricePerPassenger;
  final int passengerCount;
  final List<int> selectedSeats;
  final List<PassengerData> passengers;
  final String unitNumber;
  final String platformNumber;

  BookingData copyWith({
    int? passengerCount,
    List<int>? selectedSeats,
    List<PassengerData>? passengers,
  }) {
    return BookingData(
      origin: origin,
      destination: destination,
      travelDate: travelDate,
      cooperative: cooperative,
      cooperativeLogoPath: cooperativeLogoPath,
      departureTime: departureTime,
      arrivalTime: arrivalTime,
      pricePerPassenger: pricePerPassenger,
      passengerCount: passengerCount ?? this.passengerCount,
      selectedSeats: selectedSeats ?? this.selectedSeats,
      passengers: passengers ?? this.passengers,
      unitNumber: unitNumber,
      platformNumber: platformNumber,
    );
  }
}
