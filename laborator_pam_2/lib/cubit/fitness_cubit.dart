import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/fitness_data_model.dart';
import '../services/fitness_repository.dart';
import 'fitness_state.dart';

class FitnessCubit extends Cubit<FitnessState> {
  final FitnessRepository _repository;

  FitnessAppData? _appData;
  String _searchQuery = '';
  String _selectedFilterId = 'all';
  SortOption _sortOption = SortOption.none;
  bool _showOnlyFavorites = false;

  FitnessCubit(this._repository) : super(const FitnessLoading());

  Future<void> loadData({bool simulateError = false}) async {
    emit(FitnessLoading(
      searchQuery: _searchQuery,
      selectedFilterId: _selectedFilterId,
      sortOption: _sortOption,
      showOnlyFavorites: _showOnlyFavorites,
    ));

    try {
      _appData = await _repository.fetchFitnessData(simulateError: simulateError);
      final defaultFilter = _appData!.homePage.workoutPrograms.filters.firstWhere(
            (f) => f.selected,
        orElse: () => const FilterOptionItem(id: 'all', name: 'All Type', selected: true),
      );
      _selectedFilterId = defaultFilter.id;
      _applyFiltersAndEmit();
    } catch (e) {
      emit(FitnessError(
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
        searchQuery: _searchQuery,
        selectedFilterId: _selectedFilterId,
        sortOption: _sortOption,
        showOnlyFavorites: _showOnlyFavorites,
      ));
    }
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

  void toggleProgramFavorite(String programId) {
    if (_appData == null) return;

    final updatedItems = _appData!.homePage.workoutPrograms.items.map((item) {
      if (item.id == programId) {
        return item.copyWith(isFavorite: !item.isFavorite);
      }
      return item;
    }).toList();

    _appData = _appData!.copyWith(
      homePage: _appData!.homePage.copyWith(
        workoutPrograms: _appData!.homePage.workoutPrograms.copyWith(
          items: updatedItems,
        ),
      ),
    );

    _applyFiltersAndEmit();
  }

  void toggleGymFavorite() {
    if (_appData == null) return;

    final currentGym = _appData!.gymDetailsPage.gym;
    _appData = _appData!.copyWith(
      gymDetailsPage: _appData!.gymDetailsPage.copyWith(
        gym: currentGym.copyWith(isFavorite: !currentGym.isFavorite),
      ),
    );

    _applyFiltersAndEmit();
  }

  WorkoutProgramItem? getProgramById(String id) {
    if (_appData == null) return null;
    try {
      return _appData!.homePage.workoutPrograms.items.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  FitnessGymDetailsData? get gymDetailsData => _appData?.gymDetailsPage;

  void _applyFiltersAndEmit() {
    if (_appData == null) return;

    List<WorkoutProgramItem> result =
    List.from(_appData!.homePage.workoutPrograms.items);

    // 1. Filtrare după categorie (`all`, `pilates`, `cardio`, `boxing`, `yoga`)
    if (_selectedFilterId != 'all') {
      result = result
          .where((item) => item.inferredFilterId == _selectedFilterId)
          .toList();
    }

    // 2. Filtrare după favorite
    if (_showOnlyFavorites) {
      result = result.where((item) => item.isFavorite).toList();
    }

    // 3. Căutare după titlu
    if (_searchQuery.trim().isNotEmpty) {
      final query = _searchQuery.toLowerCase().trim();
      result = result
          .where((item) => item.title.toLowerCase().contains(query))
          .toList();
    }

    // 4. Sortare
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
        appData: _appData!,
        message: 'Nu există programe de antrenament pentru criteriile selectate.',
        searchQuery: _searchQuery,
        selectedFilterId: _selectedFilterId,
        sortOption: _sortOption,
        showOnlyFavorites: _showOnlyFavorites,
      ));
      return;
    }

    emit(FitnessSuccess(
      appData: _appData!,
      filteredPrograms: result,
      searchQuery: _searchQuery,
      selectedFilterId: _selectedFilterId,
      sortOption: _sortOption,
      showOnlyFavorites: _showOnlyFavorites,
    ));
  }
}