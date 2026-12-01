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
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Programul a fost eliminat.')),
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
                        errorBuilder: (_, __, ___) => Container(
                          color: Colors.grey.shade400,
                          child: const Icon(Icons.image, color: Colors.white),
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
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
                            Row(
                              children: [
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
                                const SizedBox(width: 8),
                                CircleAvatar(
                                  backgroundColor: const Color(0x4D000000),
                                  child: IconButton(
                                    icon: const Icon(Icons.delete_outline,
                                        color: Colors.white),
                                    onPressed: () async {
                                      await cubit.deleteProgram(program.id);
                                      if (context.mounted) Navigator.pop(context);
                                    },
                                  ),
                                ),
                              ],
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
                    Text(program.title,
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(
                      'Calorii: ${program.calories} kcal • Durată: ${program.durationMinutes} min',
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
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
}