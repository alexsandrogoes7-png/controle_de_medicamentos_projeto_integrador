class Medication {
  final String id;
  final String name;
  final int hour;    // 0-23
  final int minute;  // 0-59

  Medication({
    required this.id,
    required this.name,
    required this.hour,
    required this.minute,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'hour': hour,
        'minute': minute,
      };

  factory Medication.fromMap(Map<String, dynamic> m) => Medication(
        id: m['id'] as String,
        name: m['name'] as String,
        hour: m['hour'] as int,
        minute: m['minute'] as int,
      );
}