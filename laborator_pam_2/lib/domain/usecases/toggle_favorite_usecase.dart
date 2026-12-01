import '../entities/fitness_entities.dart';
import '../repositories/fitness_repository.dart';

class ToggleFavoriteUseCase {
  final FitnessRepository repository;

  const ToggleFavoriteUseCase(this.repository);

  Future<WorkoutProgramEntity> call(WorkoutProgramEntity program) {
    final updated = program.copyWith(isFavorite: !program.isFavorite);
    return repository.updateWorkoutFavorite(updated);
  }
}