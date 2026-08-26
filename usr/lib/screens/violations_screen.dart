import 'package:flutter/material.dart';
import '../models/violation.dart';

class ViolationsScreen extends StatelessWidget {
  const ViolationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final violations = mockViolations;
    return Scaffold(
      appBar: AppBar(title: const Text('Recent Violations')),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: violations.length,
        itemBuilder: (context, index) {
          final v = violations[index];
          return Card(
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.warning, color: Colors.red),
              ),
              title: Text(v.vehicleNumber, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${v.type}\\nLocation: ${v.location}\\nTime: ${v.timestamp.toString().substring(11, 16)}'),
              isThreeLine: true,
              trailing: ElevatedButton(
                onPressed: () {},
                child: const Text('Action'),
              ),
            ),
          );
        },
      ),
    );
  }
}
