import 'package:flutter/material.dart';
import '../data/vehicle_repository.dart';
import '../models/vehicle.dart';

class AddEditVehicleScreen extends StatefulWidget {
  final Vehicle? existingVehicle; // null = add mode, non-null = edit mode

  const AddEditVehicleScreen({super.key, this.existingVehicle});

  @override
  State<AddEditVehicleScreen> createState() => _AddEditVehicleScreenState();
}

class _AddEditVehicleScreenState extends State<AddEditVehicleScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController brandController;
  late TextEditingController modelController;
  late TextEditingController yearController;
  late TextEditingController priceController;
  late TextEditingController quantityController;
  String status = 'Available';

  bool get isEditing => widget.existingVehicle != null;

  @override
  void initState() {
    super.initState();
    final v = widget.existingVehicle;
    brandController = TextEditingController(text: v?.brand ?? '');
    modelController = TextEditingController(text: v?.model ?? '');
    yearController = TextEditingController(text: v?.year.toString() ?? '');
    priceController = TextEditingController(text: v?.price.toStringAsFixed(0) ?? '');
    quantityController = TextEditingController(text: v?.quantity.toString() ?? '');
    status = v?.status ?? 'Available';
  }

  @override
  void dispose() {
    brandController.dispose();
    modelController.dispose();
    yearController.dispose();
    priceController.dispose();
    quantityController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final vehicle = Vehicle(
      id: widget.existingVehicle?.id ?? VehicleRepository.instance.generateNewId(),
      brand: brandController.text.trim(),
      model: modelController.text.trim(),
      year: int.parse(yearController.text.trim()),
      price: double.parse(priceController.text.trim()),
      quantity: int.parse(quantityController.text.trim()),
      status: status,
    );

    if (isEditing) {
      VehicleRepository.instance.updateVehicle(vehicle);
      Navigator.pop(context, vehicle);
    } else {
      // Returned to InventoryScreen, which will add it to the repository.
      Navigator.pop(context, vehicle);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Vehicle' : 'Add Vehicle'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: brandController,
              decoration: const InputDecoration(labelText: 'Brand', border: OutlineInputBorder()),
              validator: (val) => (val == null || val.trim().isEmpty) ? 'Enter brand' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: modelController,
              decoration: const InputDecoration(labelText: 'Model', border: OutlineInputBorder()),
              validator: (val) => (val == null || val.trim().isEmpty) ? 'Enter model' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: yearController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Year', border: OutlineInputBorder()),
              validator: (val) {
                if (val == null || val.trim().isEmpty) return 'Enter year';
                if (int.tryParse(val.trim()) == null) return 'Enter a valid year';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                  labelText: 'Price (per unit)', border: OutlineInputBorder(), prefixText: 'Rs '),
              validator: (val) {
                if (val == null || val.trim().isEmpty) return 'Enter price';
                if (double.tryParse(val.trim()) == null) return 'Enter a valid price';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Quantity in Stock', border: OutlineInputBorder()),
              validator: (val) {
                if (val == null || val.trim().isEmpty) return 'Enter quantity';
                if (int.tryParse(val.trim()) == null) return 'Enter a valid number';
                return null;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: status,
              decoration: const InputDecoration(labelText: 'Status', border: OutlineInputBorder()),
              items: const [
                DropdownMenuItem(value: 'Available', child: Text('Available')),
                DropdownMenuItem(value: 'Reserved', child: Text('Reserved')),
                DropdownMenuItem(value: 'Sold Out', child: Text('Sold Out')),
              ],
              onChanged: (val) => setState(() => status = val ?? 'Available'),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.save),
              label: Text(isEditing ? 'Save Changes' : 'Add Vehicle'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                minimumSize: const Size.fromHeight(48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
