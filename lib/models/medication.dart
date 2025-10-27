class Medication {
  final String id;
  final String name;
  final int hour;    // 0-23
  final int minute;  // 0-59
  final String unidade; // "comprimido", "mL", "cápsula"
  final double quantidade; // quantidade da dose

  Medication({
    required this.id,
    required this.name,
    required this.hour,
    required this.minute,
    required this.unidade,
    required this.quantidade,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'hour': hour,
        'minute': minute,
        'unidade': unidade,
        'quantidade': quantidade,
      };

  factory Medication.fromMap(Map<String, dynamic> m) => Medication(
        id: m['id'] as String,
        name: m['name'] as String,
        hour: m['hour'] as int,
        minute: m['minute'] as int,
        unidade: m['unidade'] as String? ?? 'comprimido',
        quantidade: (m['quantidade'] as num?)?.toDouble() ?? 1.0,
      );
}
