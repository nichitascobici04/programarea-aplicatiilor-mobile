import '../../domain/entities/fitness_entities.dart';
import '../../domain/repositories/fitness_repository.dart';
import '../datasources/fitness_remote_datasource.dart';
import '../models/fitness_models.dart';

class FitnessRepositoryImpl implements FitnessRepository {
  final FitnessRemoteDataSource remoteDataSource;

  const FitnessRepositoryImpl({required this.remoteDataSource});

  @override
  Future<FitnessDashboardEntity> getFitnessDashboard({
    bool simulateError = false,
  }) {
    return remoteDataSource.fetchDashboardFromApi(simulateError: simulateError);
  }

  @override
  Future<WorkoutProgramEntity> createWorkoutProgram(
      WorkoutProgramEntity program,
      ) {
    final model = WorkoutProgramModel.fromEntity(program);
    return remoteDataSource.postWorkoutProgram(model);
  }

  @override
  Future<WorkoutProgramEntity> updateWorkoutFavorite(
      WorkoutProgramEntity program,
      ) {
    final model = WorkoutProgramModel.fromEntity(program);
    return remoteDataSource.patchWorkoutProgram(model);
  }

  @override
  Future<void> deleteWorkoutProgram(String programId) {
    return remoteDataSource.deleteWorkoutProgram(programId);
  }
}