import 'package:flutter/material.dart';
import '../data/vehicle_repository.dart';
import '../models/vehicle.dart';
import 'add_edit_vehicle_screen.dart';

class VehicleDetailsScreen extends StatefulWidget {
  final Vehicle vehicle;

  const VehicleDetailsScreen({super.key, required this.vehicle});

  @override
  State<VehicleDetailsScreen> createState() => _VehicleDetailsScreenState();
}

class _VehicleDetailsScreenState extends State<VehicleDetailsScreen> {
  late Vehicle vehicle;

  @override
  void initState() {
    super.initState();
    vehicle = widget.vehicle;
  }

  Future<void> _edit() async {
    final result = await Navigator.push<Vehicle>(
      context,
      MaterialPageRoute(builder: (_) => AddEditVehicleScreen(existingVehicle: vehicle)),
    );
    if (result != null) {
      setState(() => vehicle = result);
    }
  }

  void _delete() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Vehicle'),
        content: Text('Remove ${vehicle.brand} ${vehicle.model} from inventory?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              VehicleRepository.instance.deleteVehicle(vehicle.id);
              Navigator.pop(ctx); // close dialog
              Navigator.pop(context); // go back to inventory
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vehicle Details'),
        actions: [
          IconButton(onPressed: _edit, icon: const Icon(Icons.edit)),
          IconButton(onPressed: _delete, icon: const Icon(Icons.delete)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 45,
              backgroundColor: Colors.blue.withOpacity(0.1),
              child: const Icon(Icons.directions_car, size: 45, color: Colors.blue),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              '${vehicle.brand} ${vehicle.model}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _detailRow('Year', vehicle.year.toString()),
                  const Divider(),
                  _detailRow('Price per unit', 'Rs ${vehicle.price.toStringAsFixed(0)}'),
                  const Divider(),
                  _detailRow('Quantity in Stock', vehicle.quantity.toString()),
                  const Divider(),
                  _detailRow('Status', vehicle.status),
                  const Divider(),
                  _detailRow('Total Value', 'Rs ${(vehicle.price * vehicle.quantity).toStringAsFixed(0)}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
