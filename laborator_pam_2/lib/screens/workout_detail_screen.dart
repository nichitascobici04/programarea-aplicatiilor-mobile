import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/fitness_cubit.dart';
import '../cubit/fitness_state.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final String programId;

  const WorkoutDetailScreen({super.key, required this.programId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FitnessCubit, FitnessState>(
      builder: (context, state) {
        final cubit = context.read<FitnessCubit>();
        final program = cubit.getProgramById(programId);

        if (program == null) {
          return const Scaffold(
            body: Center(child: Text('Programul nu a fost găsit.')),
          );
        }

        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 320,
                width: double.infinity,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.network(
                        program.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey.shade400,
                            child: const Icon(Icons.image, color: Colors.white),
                          );
                        },
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 8.0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CircleAvatar(
                              backgroundColor: const Color(0x4D000000),
                              child: IconButton(
                                icon: const Icon(Icons.arrow_back,
                                    color: Colors.white),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                            CircleAvatar(
                              backgroundColor: const Color(0x4D000000),
                              child: IconButton(
                                icon: Icon(
                                  program.isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: program.isFavorite
                                      ? const Color(0xFFFF3B30)
                                      : Colors.white,
                                ),
                                onPressed: () =>
                                    cubit.toggleProgramFavorite(program.id),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (program.isPro)
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0x1A20C766),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'PRO PROGRAM',
                          style: TextStyle(
                            color: Color(0xFF20C766),
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    Text(
                      program.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildStatChip(
                          Icons.local_fire_department,
                          '${program.calories} kcal',
                        ),
                        const SizedBox(width: 12),
                        _buildStatChip(
                          Icons.access_time,
                          '${program.durationMinutes} min',
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Despre program',
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Sesiune structurată pentru ${program.title}, cu o durată de ${program.durationMinutes} minute și un consum caloric estimat la ${program.calories} kcal.',
                      style: const TextStyle(
                        color: Colors.grey,
                        height: 1.5,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF20C766), size: 18),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }
}