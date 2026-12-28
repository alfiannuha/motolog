import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class EmergencyContact {
  EmergencyContact({required this.name, required this.phone});

  final String name;
  final String phone;

  Map<String, String> toJson() => {'name': name, 'phone': phone};

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      EmergencyContact(
        name: json['name'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
      );
}

/// Emergency contacts live only on this device (secure storage); never synced.
class EmergencyContactsStore {
  static const _storage = FlutterSecureStorage();
  static const _key = 'motolog_emergency_contacts';

  Future<List<EmergencyContact>> load() async {
    final raw = await _storage.read(key: _key);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List;
      return list
          .whereType<Map<String, dynamic>>()
          .map(EmergencyContact.fromJson)
          .where((contact) => contact.name.isNotEmpty && contact.phone.isNotEmpty)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> save(List<EmergencyContact> contacts) => _storage.write(
        key: _key,
        value: jsonEncode(contacts.map((contact) => contact.toJson()).toList()),
      );
}

final emergencyContactsStore = EmergencyContactsStore();
