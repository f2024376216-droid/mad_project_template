import 'package:flutter/material.dart';
import '../data/vehicle_repository.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback onGoToInventory;

  const DashboardScreen({super.key, required this.onGoToInventory});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final repo = VehicleRepository.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Showroom Dashboard'),
      ),
      body: RefreshIndicator(
        onRefresh: () async => setState(() {}),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Welcome back 👋',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Here is what is happening in your showroom today.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                _StatCard(
                  icon: Icons.directions_car,
                  label: 'Models Listed',
                  value: repo.totalModels.toString(),
                  color: Colors.blue,
                ),
                _StatCard(
                  icon: Icons.inventory_2,
                  label: 'Total Units',
                  value: repo.totalUnits.toString(),
                  color: Colors.green,
                ),
                _StatCard(
                  icon: Icons.warning_amber_rounded,
                  label: 'Low Stock',
                  value: repo.lowStockCount.toString(),
                  color: Colors.orange,
                ),
                _StatCard(
                  icon: Icons.attach_money,
                  label: 'Inventory Value',
                  value:
                      'Rs ${(repo.totalInventoryValue / 100000).toStringAsFixed(1)}L',
                  color: Colors.purple,
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: widget.onGoToInventory,
              icon: const Icon(Icons.list_alt),
              label: const Text('View Full Inventory'),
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

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color, size: 20),
            ),
            const Spacer(),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
