import 'package:equatable/equatable.dart';
import '../../domain/entities/fitness_entities.dart';

enum SortOption {
  none('Implicit'),
  caloriesAsc('Calorii (crescător)'),
  caloriesDesc('Calorii (descrescător)'),
  durationAsc('Durată (scurt -> lung)'),
  durationDesc('Durată (lung -> scurt)');

  final String label;
  const SortOption(this.label);
}

abstract class FitnessState extends Equatable {
  final String searchQuery;
  final String selectedFilterId;
  final SortOption sortOption;
  final bool showOnlyFavorites;

  const FitnessState({
    this.searchQuery = '',
    this.selectedFilterId = 'all',
    this.sortOption = SortOption.none,
    this.showOnlyFavorites = false,
  });

  @override
  List<Object?> get props => [
    searchQuery,
    selectedFilterId,
    sortOption,
    showOnlyFavorites,
  ];
}

class FitnessLoading extends FitnessState {
  const FitnessLoading({
    super.searchQuery,
    super.selectedFilterId,
    super.sortOption,
    super.showOnlyFavorites,
  });
}

class FitnessSuccess extends FitnessState {
  final FitnessDashboardEntity dashboard;
  final List<WorkoutProgramEntity> filteredPrograms;
  final bool isSubmitting;

  const FitnessSuccess({
    required this.dashboard,
    required this.filteredPrograms,
    this.isSubmitting = false,
    super.searchQuery,
    super.selectedFilterId,
    super.sortOption,
    super.showOnlyFavorites,
  });

  @override
  List<Object?> get props => [
    dashboard,
    filteredPrograms,
    isSubmitting,
    ...super.props,
  ];
}

class FitnessEmpty extends FitnessState {
  final FitnessDashboardEntity dashboard;
  final String message;

  const FitnessEmpty({
    required this.dashboard,
    required this.message,
    super.searchQuery,
    super.selectedFilterId,
    super.sortOption,
    super.showOnlyFavorites,
  });

  @override
  List<Object?> get props => [dashboard, message, ...super.props];
}

class FitnessError extends FitnessState {
  final String errorMessage;

  const FitnessError({
    required this.errorMessage,
    super.searchQuery,
    super.selectedFilterId,
    super.sortOption,
    super.showOnlyFavorites,
  });

  @override
  List<Object?> get props => [errorMessage, ...super.props];
}