import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/fitness_cubit.dart';
import '../cubit/fitness_state.dart';
import '../models/fitness_data_model.dart';
import '../widgets/featured_plan_card.dart';
import '../widgets/workout_program_card.dart';
import 'gym_details_screen.dart';
import 'workout_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openGymDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const GymDetailsScreen()),
    );
  }

  void _openProgramDetails(BuildContext context, WorkoutProgramItem program) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WorkoutDetailScreen(programId: program.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<FitnessCubit, FitnessState>(
          builder: (context, state) {
            final cubit = context.read<FitnessCubit>();

            if (state is FitnessLoading) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Color(0xFF20C766)),
                    SizedBox(height: 14),
                    Text(
                      'Se încarcă datele din lab_v3.json...',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              );
            }

            if (state is FitnessError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline,
                          color: Color(0xFFFF3B30), size: 54),
                      const SizedBox(height: 12),
                      Text(
                        state.errorMessage,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 18),
                      ElevatedButton.icon(
                        onPressed: () => cubit.loadData(),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reîncearcă'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF20C766),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            final FitnessAppData appData = (state is FitnessSuccess)
                ? state.appData
                : (state as FitnessEmpty).appData;

            final header = appData.homePage.header;
            final challenge = appData.homePage.todaysChallenge;
            final featuredPlans = appData.homePage.featuredPlans;
            final filters = appData.homePage.workoutPrograms.filters;
            final gymInfo = appData.gymDetailsPage.gym;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header din JSON (`date`, `greeting`, `hasUnread`)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            header.date,
                            style: const TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            header.greeting,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: cubit.toggleFavoritesFilter,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: state.showOnlyFavorites
                                    ? const Color(0xFFFF3B30)
                                    : Colors.transparent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: state.showOnlyFavorites
                                      ? const Color(0xFFFF3B30)
                                      : Colors.grey.shade300,
                                ),
                              ),
                              child: Icon(
                                state.showOnlyFavorites
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                size: 22,
                                color: state.showOnlyFavorites
                                    ? Colors.white
                                    : Colors.black87,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'reload') {
                                cubit.loadData();
                              } else if (value == 'error') {
                                cubit.loadData(simulateError: true);
                              }
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'reload',
                                child: Text('Reîncarcă JSON'),
                              ),
                              PopupMenuItem(
                                value: 'error',
                                child: Text('Simulează stare Error'),
                              ),
                            ],
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Stack(
                                children: [
                                  const Icon(Icons.notifications_none, size: 22),
                                  if (header.hasUnread)
                                    Positioned(
                                      right: 0,
                                      top: 0,
                                      child: Container(
                                        width: 8,
                                        height: 8,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFFF3B30),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Bara de căutare
                  TextField(
                    controller: _searchController,
                    onChanged: cubit.updateSearchQuery,
                    decoration: InputDecoration(
                      hintText: 'Caută program de antrenament...',
                      hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      suffixIcon: state.searchQuery.isNotEmpty
                          ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          cubit.updateSearchQuery('');
                        },
                      )
                          : null,
                      filled: true,
                      fillColor: const Color(0xFFF8F9FA),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Card: Today's Challenge din JSON
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1C1E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              challenge.title,
                              style: const TextStyle(color: Colors.grey, fontSize: 13),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              challenge.activity,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 50,
                              height: 50,
                              child: CircularProgressIndicator(
                                value: challenge.progress,
                                strokeWidth: 5,
                                backgroundColor: Colors.white24,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Color(0xFF20C766),
                                ),
                              ),
                            ),
                            Text(
                              '${challenge.completed}/${challenge.total}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Featured Plan din JSON (navighează către fitnessGymDetailsPage)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Featured Plan',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      TextButton(
                        onPressed: () => _openGymDetails(context),
                        child: Text(
                          gymInfo.name,
                          style: const TextStyle(
                            color: Color(0xFF20C766),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 160,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: featuredPlans.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 15),
                      itemBuilder: (context, index) {
                        final plan = featuredPlans[index];
                        return FeaturedPlanCard(
                          plan: plan,
                          onTap: () => _openGymDetails(context),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Workout Programs + Sortare
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Workout Programs',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      PopupMenuButton<SortOption>(
                        onSelected: cubit.updateSortOption,
                        itemBuilder: (context) => SortOption.values
                            .map(
                              (option) => PopupMenuItem(
                            value: option,
                            child: Row(
                              children: [
                                Icon(
                                  state.sortOption == option
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_off,
                                  size: 16,
                                  color: const Color(0xFF20C766),
                                ),
                                const SizedBox(width: 8),
                                Text(option.label,
                                    style: const TextStyle(fontSize: 13)),
                              ],
                            ),
                          ),
                        )
                            .toList(),
                        child: const Row(
                          children: [
                            Icon(Icons.sort, size: 18, color: Color(0xFF20C766)),
                            SizedBox(width: 4),
                            Text(
                              'Sort',
                              style: TextStyle(
                                color: Color(0xFF20C766),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Filtre dinamice din `workoutPrograms.filters`
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: filters.map((filter) {
                        final isSelected = state.selectedFilterId == filter.id;
                        return GestureDetector(
                          onTap: () => cubit.selectFilter(filter.id),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF20C766)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFF20C766)
                                    : Colors.grey.shade300,
                              ),
                            ),
                            child: Text(
                              filter.name,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.grey,
                                fontSize: 13,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Stare Empty vs Stare Success
                  if (state is FitnessEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.search_off,
                                size: 48, color: Colors.grey.shade400),
                            const SizedBox(height: 12),
                            Text(
                              state.message,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.grey, fontSize: 14),
                            ),
                            const SizedBox(height: 14),
                            OutlinedButton(
                              onPressed: () {
                                _searchController.clear();
                                cubit.resetFilters();
                              },
                              child: const Text(
                                'Resetează filtrele',
                                style: TextStyle(color: Color(0xFF20C766)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (state is FitnessSuccess)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.filteredPrograms.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                        childAspectRatio: 0.78,
                      ),
                      itemBuilder: (context, index) {
                        final program = state.filteredPrograms[index];
                        return WorkoutProgramCard(
                          program: program,
                          onTap: () => _openProgramDetails(context, program),
                          onFavoriteToggle: () =>
                              cubit.toggleProgramFavorite(program.id),
                        );
                      },
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}