import 'package:flutter/material.dart';
import '../models/medication.dart';

class MedicationTile extends StatelessWidget {
  final Medication med;
  final VoidCallback onDeleted;
  const MedicationTile({super.key, required this.med, required this.onDeleted});

  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay(hour: med.hour, minute: med.minute).format(context);
    return ListTile(
      title: Text(med.name),
      subtitle: Text(time),
      trailing: IconButton(icon: const Icon(Icons.delete), onPressed: onDeleted),
    );
  }
}