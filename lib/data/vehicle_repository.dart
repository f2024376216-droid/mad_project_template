import '../models/vehicle.dart';

/// Simple in-memory data store (singleton).
/// In a real app you'd replace this with a database or API calls,
/// but this keeps the demo app easy to run with zero setup.
class VehicleRepository {
  VehicleRepository._internal();
  static final VehicleRepository instance = VehicleRepository._internal();

  final List<Vehicle> _vehicles = [
    Vehicle(
      id: '1',
      brand: 'Toyota',
      model: 'Corolla Altis',
      year: 2023,
      price: 6500000,
      quantity: 5,
      status: 'Available',
    ),
    Vehicle(
      id: '2',
      brand: 'Honda',
      model: 'Civic',
      year: 2024,
      price: 7200000,
      quantity: 3,
      status: 'Available',
    ),
    Vehicle(
      id: '3',
      brand: 'Suzuki',
      model: 'Alto',
      year: 2022,
      price: 2500000,
      quantity: 0,
      status: 'Sold Out',
    ),
  ];

  List<Vehicle> get vehicles => List.unmodifiable(_vehicles);

  void addVehicle(Vehicle vehicle) {
    _vehicles.add(vehicle);
  }

  void updateVehicle(Vehicle updated) {
    final index = _vehicles.indexWhere((v) => v.id == updated.id);
    if (index != -1) {
      _vehicles[index] = updated;
    }
  }

  void deleteVehicle(String id) {
    _vehicles.removeWhere((v) => v.id == id);
  }

  double get totalInventoryValue =>
      _vehicles.fold(0.0, (sum, v) => sum + (v.price * v.quantity));

  int get totalUnits => _vehicles.fold(0, (sum, v) => sum + v.quantity);

  int get totalModels => _vehicles.length;

  int get lowStockCount => _vehicles.where((v) => v.quantity <= 1).length;

  String generateNewId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
