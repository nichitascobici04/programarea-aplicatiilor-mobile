import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/fitness_entities.dart';
import '../../domain/usecases/create_workout_usecase.dart';
import '../../domain/usecases/delete_workout_usecase.dart';
import '../../domain/usecases/get_fitness_data_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import 'fitness_state.dart';

class FitnessCubit extends Cubit<FitnessState> {
  final GetFitnessDataUseCase getFitnessDataUseCase;
  final CreateWorkoutProgramUseCase createWorkoutProgramUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;
  final DeleteWorkoutProgramUseCase deleteWorkoutProgramUseCase;

  FitnessDashboardEntity? _dashboard;
  String _searchQuery = '';
  String _selectedFilterId = 'all';
  SortOption _sortOption = SortOption.none;
  bool _showOnlyFavorites = false;

  FitnessCubit({
    required this.getFitnessDataUseCase,
    required this.createWorkoutProgramUseCase,
    required this.toggleFavoriteUseCase,
    required this.deleteWorkoutProgramUseCase,
  }) : super(const FitnessLoading());

  FitnessDashboardEntity? get dashboard => _dashboard;

  Future<void> loadDashboard({bool simulateError = false}) async {
    emit(FitnessLoading(
      searchQuery: _searchQuery,
      selectedFilterId: _selectedFilterId,
      sortOption: _sortOption,
      showOnlyFavorites: _showOnlyFavorites,
    ));

    try {
      _dashboard = await getFitnessDataUseCase(simulateError: simulateError);
      _applyFiltersAndEmit();
    } catch (e) {
      emit(FitnessError(
        errorMessage: e.toString().replaceFirst('ApiException: ', ''),
        searchQuery: _searchQuery,
        selectedFilterId: _selectedFilterId,
        sortOption: _sortOption,
        showOnlyFavorites: _showOnlyFavorites,
      ));
    }
  }

  Future<void> addWorkoutProgram({
    required String title,
    required int calories,
    required int durationMinutes,
    required bool isPro,
  }) async {
    if (_dashboard == null) return;

    final newProgram = WorkoutProgramEntity(
      id: 'wp_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      calories: calories,
      durationMinutes: durationMinutes,
      isPro: isPro,
      imageUrl:
      'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&w=600&q=85',
      isFavorite: false,
    );

    _applyFiltersAndEmit(isSubmitting: true);

    try {
      final created = await createWorkoutProgramUseCase(newProgram);
      final updatedPrograms = [..._dashboard!.programs, created];
      _dashboard = _dashboard!.copyWith(programs: updatedPrograms);
      _applyFiltersAndEmit(isSubmitting: false);
    } catch (e) {
      _applyFiltersAndEmit(isSubmitting: false);
      emit(FitnessError(
        errorMessage: e.toString(),
        searchQuery: _searchQuery,
        selectedFilterId: _selectedFilterId,
        sortOption: _sortOption,
        showOnlyFavorites: _showOnlyFavorites,
      ));
    }
  }

  Future<void> toggleProgramFavorite(String programId) async {
    if (_dashboard == null) return;

    final index = _dashboard!.programs.indexWhere((p) => p.id == programId);
    if (index == -1) return;

    final current = _dashboard!.programs[index];
    final updatedItem = await toggleFavoriteUseCase(current);

    final updatedList = List<WorkoutProgramEntity>.from(_dashboard!.programs);
    updatedList[index] = updatedItem;

    _dashboard = _dashboard!.copyWith(programs: updatedList);
    _applyFiltersAndEmit();
  }

  Future<void> deleteProgram(String programId) async {
    if (_dashboard == null) return;

    await deleteWorkoutProgramUseCase(programId);
    final updatedList =
    _dashboard!.programs.where((item) => item.id != programId).toList();
    _dashboard = _dashboard!.copyWith(programs: updatedList);
    _applyFiltersAndEmit();
  }

  void toggleGymFavorite() {
    if (_dashboard == null) return;
    final updatedGym = _dashboard!.gymDetails.copyWith(
      isFavorite: !_dashboard!.gymDetails.isFavorite,
    );
    _dashboard = _dashboard!.copyWith(gymDetails: updatedGym);
    _applyFiltersAndEmit();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    _applyFiltersAndEmit();
  }

  void selectFilter(String filterId) {
    _selectedFilterId = filterId;
    _applyFiltersAndEmit();
  }

  void updateSortOption(SortOption option) {
    _sortOption = option;
    _applyFiltersAndEmit();
  }

  void toggleFavoritesFilter() {
    _showOnlyFavorites = !_showOnlyFavorites;
    _applyFiltersAndEmit();
  }

  void resetFilters() {
    _searchQuery = '';
    _selectedFilterId = 'all';
    _sortOption = SortOption.none;
    _showOnlyFavorites = false;
    _applyFiltersAndEmit();
  }

  WorkoutProgramEntity? getProgramById(String id) {
    if (_dashboard == null) return null;
    try {
      return _dashboard!.programs.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  void _applyFiltersAndEmit({bool isSubmitting = false}) {
    if (_dashboard == null) return;

    List<WorkoutProgramEntity> result = List.from(_dashboard!.programs);

    if (_selectedFilterId != 'all') {
      result = result
          .where((item) => item.inferredFilterId == _selectedFilterId)
          .toList();
    }

    if (_showOnlyFavorites) {
      result = result.where((item) => item.isFavorite).toList();
    }

    if (_searchQuery.trim().isNotEmpty) {
      final q = _searchQuery.toLowerCase().trim();
      result = result
          .where((item) => item.title.toLowerCase().contains(q))
          .toList();
    }

    switch (_sortOption) {
      case SortOption.caloriesAsc:
        result.sort((a, b) => a.calories.compareTo(b.calories));
        break;
      case SortOption.caloriesDesc:
        result.sort((a, b) => b.calories.compareTo(a.calories));
        break;
      case SortOption.durationAsc:
        result.sort((a, b) => a.durationMinutes.compareTo(b.durationMinutes));
        break;
      case SortOption.durationDesc:
        result.sort((a, b) => b.durationMinutes.compareTo(a.durationMinutes));
        break;
      case SortOption.none:
        break;
    }

    if (result.isEmpty) {
      emit(FitnessEmpty(
        dashboard: _dashboard!,
        message: 'Nu există programe pentru filtrele curente.',
        searchQuery: _searchQuery,
        selectedFilterId: _selectedFilterId,
        sortOption: _sortOption,
        showOnlyFavorites: _showOnlyFavorites,
      ));
      return;
    }

    emit(FitnessSuccess(
      dashboard: _dashboard!,
      filteredPrograms: result,
      isSubmitting: isSubmitting,
      searchQuery: _searchQuery,
      selectedFilterId: _selectedFilterId,
      sortOption: _sortOption,
      showOnlyFavorites: _showOnlyFavorites,
    ));
  }
}