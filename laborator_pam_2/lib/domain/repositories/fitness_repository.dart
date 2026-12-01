import '../entities/fitness_entities.dart';

abstract class FitnessRepository {
  Future<FitnessDashboardEntity> getFitnessDashboard({bool simulateError = false});
  Future<WorkoutProgramEntity> createWorkoutProgram(WorkoutProgramEntity program);
  Future<WorkoutProgramEntity> updateWorkoutFavorite(WorkoutProgramEntity program);
  Future<void> deleteWorkoutProgram(String programId);
}