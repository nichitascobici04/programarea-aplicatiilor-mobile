import 'dart:convert';
import 'package:flutter/services.dart';
import '../../core/network/api_exception.dart';
import '../models/fitness_models.dart';

abstract class FitnessRemoteDataSource {
  Future<FitnessDashboardModel> fetchDashboardFromApi({bool simulateError = false});
  Future<WorkoutProgramModel> postWorkoutProgram(WorkoutProgramModel model);
  Future<WorkoutProgramModel> patchWorkoutProgram(WorkoutProgramModel model);
  Future<void> deleteWorkoutProgram(String programId);
}

class FitnessRemoteDataSourceImpl implements FitnessRemoteDataSource {
  @override
  Future<FitnessDashboardModel> fetchDashboardFromApi({bool simulateError = false}) async {
    await Future.delayed(const Duration(milliseconds: 600));

    if (simulateError) {
      throw const ApiException(
        'Eroare la conectarea cu serverul (Simulată).',
        statusCode: 500,
      );
    }

    try {
      final jsonString = await rootBundle.loadString('assets/data/lab_v3.json');
      final Map<String, dynamic> decoded = json.decode(jsonString) as Map<String, dynamic>;
      return FitnessDashboardModel.fromJson(decoded);
    } catch (e) {
      throw ApiException('Eroare la parsarea datelor: $e');
    }
  }

  @override
  Future<WorkoutProgramModel> postWorkoutProgram(WorkoutProgramModel model) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return model;
  }

  @override
  Future<WorkoutProgramModel> patchWorkoutProgram(WorkoutProgramModel model) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return model;
  }

  @override
  Future<void> deleteWorkoutProgram(String programId) async {
    await Future.delayed(const Duration(milliseconds: 200));
  }
}