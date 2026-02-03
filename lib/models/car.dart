class Car {
  final String id;
  final String make;
  final String model;
  final int year;
  final double price;
  final double downPayment;
  final String mileage; // keeping as string for "40k" format or int
  final String location;
  final String imageUrl;
  final String color;
  bool isSold;

  Car({
    required this.id,
    required this.make,
    required this.model,
    required this.year,
    required this.price,
    required this.downPayment,
    required this.mileage,
    required this.location,
    required this.imageUrl,
    required this.color,
    this.isSold = false,
  });

  String get title => '$year $make $model';
}
