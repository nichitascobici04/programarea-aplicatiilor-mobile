import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/fitness_data_model.dart';

class FitnessRepository {
  Future<FitnessAppData> fetchFitnessData({bool simulateError = false}) async {
    // Simulăm încărcarea asincronă pentru a demonstra starea Loading
    await Future.delayed(const Duration(milliseconds: 900));

    if (simulateError) {
      throw Exception('Nu s-au putut încărca datele din fișierul lab_v3.json.');
    }

    try {
      final String jsonString =
      await rootBundle.loadString('assets/data/lab_v3.json');
      final Map<String, dynamic> decodedMap =
      json.decode(jsonString) as Map<String, dynamic>;

      return FitnessAppData.fromJson(decodedMap);
    } catch (e) {
      throw Exception('Eroare la citirea sau parsarea JSON: $e');
    }
  }
}