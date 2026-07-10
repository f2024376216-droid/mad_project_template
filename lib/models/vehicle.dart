class Vehicle {
  String id;
  String brand;
  String model;
  int year;
  double price;
  int quantity;
  String status; // Available, Reserved, Sold Out

  Vehicle({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.price,
    required this.quantity,
    this.status = 'Available',
  });
}
