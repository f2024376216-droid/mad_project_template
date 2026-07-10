import 'package:flutter/material.dart';
import '../data/vehicle_repository.dart';
import '../models/vehicle.dart';
import 'add_edit_vehicle_screen.dart';
import 'vehicle_details_screen.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final repo = VehicleRepository.instance;
  String query = '';

  List<Vehicle> get filtered {
    if (query.isEmpty) return repo.vehicles;
    final q = query.toLowerCase();
    return repo.vehicles
        .where((v) =>
            v.brand.toLowerCase().contains(q) ||
            v.model.toLowerCase().contains(q))
        .toList();
  }

  Future<void> _openAddScreen() async {
    final result = await Navigator.push<Vehicle>(
      context,
      MaterialPageRoute(builder: (_) => const AddEditVehicleScreen()),
    );
    if (result != null) {
      setState(() => repo.addVehicle(result));
    }
  }

  Future<void> _openDetails(Vehicle vehicle) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => VehicleDetailsScreen(vehicle: vehicle)),
    );
    setState(() {}); // refresh in case it was edited/deleted
  }

  @override
  Widget build(BuildContext context) {
    final list = filtered;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by brand or model...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                isDense: true,
              ),
              onChanged: (val) => setState(() => query = val),
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('No vehicles found.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final v = list[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: _statusColor(v.status).withOpacity(0.15),
                            child: Icon(Icons.directions_car, color: _statusColor(v.status)),
                          ),
                          title: Text('${v.brand} ${v.model}'),
                          subtitle: Text(
                              '${v.year} • Qty: ${v.quantity} • Rs ${v.price.toStringAsFixed(0)}'),
                          trailing: Chip(
                            label: Text(
                              v.status,
                              style: const TextStyle(fontSize: 11, color: Colors.white),
                            ),
                            backgroundColor: _statusColor(v.status),
                            padding: EdgeInsets.zero,
                          ),
                          onTap: () => _openDetails(v),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add Vehicle'),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Available':
        return Colors.green;
      case 'Reserved':
        return Colors.orange;
      case 'Sold Out':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
