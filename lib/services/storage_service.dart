import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/medication.dart';

class StorageService {
  static const _key = 'medications';

  Future<List<Medication>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List;
    return list.map((e) => Medication.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  Future<void> save(List<Medication> meds) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(meds.map((m) => m.toMap()).toList());
    await prefs.setString(_key, encoded);
  }
}