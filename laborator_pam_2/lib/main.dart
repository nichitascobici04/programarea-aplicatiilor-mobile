import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/datasources/fitness_remote_datasource.dart';
import 'data/repositories/fitness_repository_impl.dart';
import 'domain/usecases/create_workout_usecase.dart';
import 'domain/usecases/delete_workout_usecase.dart';
import 'domain/usecases/get_fitness_data_usecase.dart';
import 'domain/usecases/toggle_favorite_usecase.dart';
import 'presentation/cubit/fitness_cubit.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  runApp(const FitnessCleanApp());
}

class FitnessCleanApp extends StatelessWidget {
  const FitnessCleanApp({super.key});

  @override
  Widget build(BuildContext context) {
    final remoteDataSource = FitnessRemoteDataSourceImpl();
    final repository = FitnessRepositoryImpl(remoteDataSource: remoteDataSource);

    return BlocProvider(
      create: (_) => FitnessCubit(
        getFitnessDataUseCase: GetFitnessDataUseCase(repository),
        createWorkoutProgramUseCase: CreateWorkoutProgramUseCase(repository),
        toggleFavoriteUseCase: ToggleFavoriteUseCase(repository),
        deleteWorkoutProgramUseCase: DeleteWorkoutProgramUseCase(repository),
      )..loadDashboard(),
      child: MaterialApp(
        title: 'Fitness Clean Architecture - Lab 4',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFFFAFAFA),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF20C766),
            primary: const Color(0xFF20C766),
          ),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}