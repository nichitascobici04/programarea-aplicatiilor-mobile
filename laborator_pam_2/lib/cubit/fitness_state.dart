import 'package:equatable/equatable.dart';
import '../models/fitness_data_model.dart';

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
  final FitnessAppData appData;
  final List<WorkoutProgramItem> filteredPrograms;

  const FitnessSuccess({
    required this.appData,
    required this.filteredPrograms,
    super.searchQuery,
    super.selectedFilterId,
    super.sortOption,
    super.showOnlyFavorites,
  });

  @override
  List<Object?> get props => [
    appData,
    filteredPrograms,
    ...super.props,
  ];
}

class FitnessEmpty extends FitnessState {
  final FitnessAppData appData;
  final String message;

  const FitnessEmpty({
    required this.appData,
    required this.message,
    super.searchQuery,
    super.selectedFilterId,
    super.sortOption,
    super.showOnlyFavorites,
  });

  @override
  List<Object?> get props => [appData, message, ...super.props];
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