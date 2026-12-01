import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/fitness_entities.dart';
import '../cubit/fitness_cubit.dart';
import '../cubit/fitness_state.dart';
import '../widgets/add_workout_dialog.dart';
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

  void _openAddDialog(BuildContext context, FitnessCubit cubit) {
    showDialog(
      context: context,
      builder: (_) => AddWorkoutDialog(
        onSubmit: (title, calories, durationMinutes, isPro) async {
          await cubit.addWorkoutProgram(
            title: title,
            calories: calories,
            durationMinutes: durationMinutes,
            isPro: isPro,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF20C766),
        foregroundColor: Colors.white,
        onPressed: () => _openAddDialog(context, context.read<FitnessCubit>()),
        child: const Icon(Icons.add),
      ),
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
                    Text('Se preiau datele prin HTTP...',
                        style: TextStyle(color: Colors.grey)),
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
                      Text(state.errorMessage, textAlign: TextAlign.center),
                      const SizedBox(height: 18),
                      ElevatedButton.icon(
                        onPressed: () => cubit.loadDashboard(),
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

            final dashboard = (state is FitnessSuccess)
                ? state.dashboard
                : (state as FitnessEmpty).dashboard;

            return SingleChildScrollView(
              padding:
              const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(dashboard.header.date,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 13)),
                          const SizedBox(height: 4),
                          Text(dashboard.header.greeting,
                              style: const TextStyle(
                                  fontSize: 22, fontWeight: FontWeight.bold)),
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
                              if (value == 'refresh') {
                                cubit.loadDashboard();
                              } else if (value == 'error') {
                                cubit.loadDashboard(simulateError: true);
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                  value: 'refresh',
                                  child: Text('Sincronizare REST API')),
                              PopupMenuItem(
                                  value: 'error',
                                  child: Text('Simulează eroare HTTP')),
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
                                  if (dashboard.header.hasUnreadNotifications)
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
                  TextField(
                    controller: _searchController,
                    onChanged: cubit.updateSearchQuery,
                    decoration: InputDecoration(
                      hintText: 'Caută program...',
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFFF8F9FA),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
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
                            Text(dashboard.challenge.title,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 13)),
                            const SizedBox(height: 6),
                            Text(dashboard.challenge.activity,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 50,
                              height: 50,
                              child: CircularProgressIndicator(
                                value: dashboard.challenge.progress,
                                strokeWidth: 5,
                                backgroundColor: Colors.white24,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                    Color(0xFF20C766)),
                              ),
                            ),
                            Text(
                              '${dashboard.challenge.completed}/${dashboard.challenge.total}',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Featured Plan',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const GymDetailsScreen()),
                        ),
                        child: Text(dashboard.gymDetails.name,
                            style: const TextStyle(
                                color: Color(0xFF20C766), fontSize: 12)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 160,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: dashboard.featuredPlans.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 15),
                      itemBuilder: (context, index) {
                        final FeaturedPlanEntity plan =
                        dashboard.featuredPlans[index];
                        return FeaturedPlanCard(
                          plan: plan,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const GymDetailsScreen()),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Workout Programs',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      PopupMenuButton<SortOption>(
                        onSelected: cubit.updateSortOption,
                        itemBuilder: (_) => SortOption.values
                            .map((opt) => PopupMenuItem(
                          value: opt,
                          child: Text(opt.label,
                              style: const TextStyle(fontSize: 13)),
                        ))
                            .toList(),
                        child: const Row(
                          children: [
                            Icon(Icons.sort, size: 18, color: Color(0xFF20C766)),
                            SizedBox(width: 4),
                            Text('Sort',
                                style: TextStyle(
                                    color: Color(0xFF20C766),
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: dashboard.filters.map((filter) {
                        final selected = state.selectedFilterId == filter.id;
                        return GestureDetector(
                          onTap: () => cubit.selectFilter(filter.id),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFF20C766)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: selected
                                    ? const Color(0xFF20C766)
                                    : Colors.grey.shade300,
                              ),
                            ),
                            child: Text(
                              filter.name,
                              style: TextStyle(
                                color: selected ? Colors.white : Colors.grey,
                                fontSize: 13,
                                fontWeight: selected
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
                  if (state is FitnessEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Column(
                          children: [
                            Text(state.message,
                                style: const TextStyle(color: Colors.grey)),
                            const SizedBox(height: 12),
                            OutlinedButton(
                              onPressed: () {
                                _searchController.clear();
                                cubit.resetFilters();
                              },
                              child: const Text('Resetează filtrele',
                                  style: TextStyle(color: Color(0xFF20C766))),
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
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  WorkoutDetailScreen(programId: program.id),
                            ),
                          ),
                          onFavoriteToggle: () =>
                              cubit.toggleProgramFavorite(program.id),
                        );
                      },
                    ),
                  const SizedBox(height: 70),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}