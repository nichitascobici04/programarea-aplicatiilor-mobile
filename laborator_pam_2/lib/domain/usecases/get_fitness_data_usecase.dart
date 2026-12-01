import '../entities/fitness_entities.dart';
import '../repositories/fitness_repository.dart';

class GetFitnessDataUseCase {
  final FitnessRepository repository;

  const GetFitnessDataUseCase(this.repository);

  Future<FitnessDashboardEntity> call({bool simulateError = false}) {
    return repository.getFitnessDashboard(simulateError: simulateError);
  }
}