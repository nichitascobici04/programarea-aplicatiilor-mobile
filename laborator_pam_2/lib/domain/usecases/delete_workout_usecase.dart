import '../repositories/fitness_repository.dart';

class DeleteWorkoutProgramUseCase {
  final FitnessRepository repository;

  const DeleteWorkoutProgramUseCase(this.repository);

  Future<void> call(String programId) {
    return repository.deleteWorkoutProgram(programId);
  }
}