import 'package:flutter/material.dart';
import '../models/medication.dart';
import '../services/storage_service.dart';
import 'add_medication_screen.dart';
import '../main.dart'; // Para cancelamento de notificações

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StorageService _storage = StorageService();
  List<Medication> _meds = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await _storage.load();
    setState(() => _meds = list);
  }

  Future<void> _add() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddMedicationScreen()),
    );
    if (result == true) await _load();
  }

  String _formatTime(Medication med) =>
      '${med.hour.toString().padLeft(2, '0')}:${med.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(
        title: const Text(
          'Controle de Medicamentos',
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
      body: _meds.isEmpty
          ? const Center(
              child: Text(
                'Nenhum lembrete adicionado ainda.',
                style: TextStyle(fontSize: 16, fontFamily: 'Poppins'),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(10),
              child: ListView.builder(
                itemCount: _meds.length,
                itemBuilder: (_, i) {
                  final med = _meds[i];
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: const Icon(Icons.medication, color: Color(0xFFE53935)),
                      title: Text(
                        med.name,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        '${med.quantidade} ${med.unidade} • Horário: ${_formatTime(med)}',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Color(0xFFE53935)),
                        onPressed: () async {
                          _meds.removeAt(i);
                          await _storage.save(_meds);
                          await notificationService.cancel(med.id.hashCode);
                          setState(() {});
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _add,
        backgroundColor: const Color(0xFF1976D2),
        icon: const Icon(Icons.add_alarm, color: Colors.white),
        label: const Text(
          'Adicionar Lembrete',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
