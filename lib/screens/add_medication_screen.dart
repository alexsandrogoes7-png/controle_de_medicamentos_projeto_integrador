import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/medication.dart';
import '../services/storage_service.dart';
import '../main.dart'; // Importa o notificationService global

class AddMedicationScreen extends StatefulWidget {
  const AddMedicationScreen({super.key});

  @override
  State<AddMedicationScreen> createState() => _AddMedicationScreenState();
}

class _AddMedicationScreenState extends State<AddMedicationScreen> {
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  TimeOfDay _time = TimeOfDay.now();
  String _selectedUnit = 'comprimido';

  final StorageService _storage = StorageService();

  final List<String> _units = ['comprimido', 'mL', 'cápsula'];

  Future<void> _pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: _time,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF1976D2),
            onPrimary: Colors.white,
            onSurface: Colors.black,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(foregroundColor: Color(0xFF1976D2)),
          ),
        ),
        child: child!,
      ),
    );
    if (t != null) setState(() => _time = t);
  }

  Future<void> _save() async {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Digite o nome do remédio')),
      );
      return;
    }

    double quantidade = double.tryParse(_quantityController.text) ?? 1.0;
    if (quantidade <= 0) quantidade = 1.0;

    final meds = await _storage.load();
    final med = Medication(
      id: const Uuid().v4(),
      name: _nameController.text.trim(),
      hour: _time.hour,
      minute: _time.minute,
      unidade: _selectedUnit,
      quantidade: quantidade,
    );
    meds.add(med);
    await _storage.save(meds);

    Navigator.pop(context, true);

    // Agenda notificação diária
    await notificationService.scheduleDailyNotification(
      id: med.id.hashCode,
      title: 'Hora do remédio',
      body: 'Hora de tomar ${med.quantidade} ${med.unidade} de ${med.name}',
      time: TimeOfDay(hour: med.hour, minute: med.minute),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(
        title: const Text(
          'Adicionar Lembrete',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1976D2),
        centerTitle: true,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Nome do remédio
            TextField(
              controller: _nameController,
              style: const TextStyle(fontFamily: 'Poppins', fontSize: 18),
              decoration: InputDecoration(
                labelText: 'Nome do remédio',
                labelStyle: const TextStyle(fontFamily: 'Poppins'),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            // Quantidade e unidade
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _quantityController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    style: const TextStyle(fontFamily: 'Poppins', fontSize: 16),
                    decoration: InputDecoration(
                      labelText: 'Quantidade',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedUnit,
                    items: _units
                        .map((unit) => DropdownMenuItem(
                              value: unit,
                              child: Text(unit, style: const TextStyle(fontFamily: 'Poppins')),
                            ))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _selectedUnit = v);
                    },
                    decoration: InputDecoration(
                      labelText: 'Unidade',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Hora
            Row(
              children: [
                Text(
                  'Hora: ${_time.format(context)}',
                  style: const TextStyle(fontSize: 16, fontFamily: 'Poppins'),
                ),
                const Spacer(),
                TextButton(
                  onPressed: _pickTime,
                  child: const Text(
                    'Selecionar Hora',
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Poppins',
                      color: Color(0xFF1976D2),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Botão salvar
            ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1976D2),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
              ),
              child: const Text(
                'Salvar',
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'Poppins',
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
