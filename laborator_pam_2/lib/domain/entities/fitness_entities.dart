import 'package:equatable/equatable.dart';

class FitnessDashboardEntity extends Equatable {
  final HeaderEntity header;
  final ChallengeEntity challenge;
  final List<FeaturedPlanEntity> featuredPlans;
  final List<FilterEntity> filters;
  final List<WorkoutProgramEntity> programs;
  final GymDetailsEntity gymDetails;

  const FitnessDashboardEntity({
    required this.header,
    required this.challenge,
    required this.featuredPlans,
    required this.filters,
    required this.programs,
    required this.gymDetails,
  });

  FitnessDashboardEntity copyWith({
    List<WorkoutProgramEntity>? programs,
    GymDetailsEntity? gymDetails,
  }) {
    return FitnessDashboardEntity(
      header: header,
      challenge: challenge,
      featuredPlans: featuredPlans,
      filters: filters,
      programs: programs ?? this.programs,
      gymDetails: gymDetails ?? this.gymDetails,
    );
  }

  @override
  List<Object?> get props => [
    header,
    challenge,
    featuredPlans,
    filters,
    programs,
    gymDetails,
  ];
}

class HeaderEntity extends Equatable {
  final String date;
  final String greeting;
  final bool hasUnreadNotifications;

  const HeaderEntity({
    required this.date,
    required this.greeting,
    required this.hasUnreadNotifications,
  });

  @override
  List<Object?> get props => [date, greeting, hasUnreadNotifications];
}

class ChallengeEntity extends Equatable {
  final String title;
  final String activity;
  final int completed;
  final int total;
  final double progress;

  const ChallengeEntity({
    required this.title,
    required this.activity,
    required this.completed,
    required this.total,
    required this.progress,
  });

  @override
  List<Object?> get props => [title, activity, completed, total, progress];
}

class FeaturedPlanEntity extends Equatable {
  final String id;
  final String title;
  final String duration;
  final String frequency;
  final String actionLabel;
  final String imageUrl;

  const FeaturedPlanEntity({
    required this.id,
    required this.title,
    required this.duration,
    required this.frequency,
    required this.actionLabel,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    duration,
    frequency,
    actionLabel,
    imageUrl,
  ];
}

class FilterEntity extends Equatable {
  final String id;
  final String name;
  final bool selected;

  const FilterEntity({
    required this.id,
    required this.name,
    required this.selected,
  });

  @override
  List<Object?> get props => [id, name, selected];
}

class WorkoutProgramEntity extends Equatable {
  final String id;
  final String title;
  final int calories;
  final int durationMinutes;
  final bool isPro;
  final String imageUrl;
  final bool isFavorite;

  const WorkoutProgramEntity({
    required this.id,
    required this.title,
    required this.calories,
    required this.durationMinutes,
    required this.isPro,
    required this.imageUrl,
    this.isFavorite = false,
  });

  String get inferredFilterId {
    final lower = title.toLowerCase();
    if (lower.contains('yoga')) return 'yoga';
    if (lower.contains('cardio')) return 'cardio';
    if (lower.contains('pilates')) return 'pilates';
    if (lower.contains('arm') || lower.contains('boxing')) return 'boxing';
    return 'all';
  }

  WorkoutProgramEntity copyWith({
    String? title,
    int? calories,
    int? durationMinutes,
    bool? isPro,
    String? imageUrl,
    bool? isFavorite,
  }) {
    return WorkoutProgramEntity(
      id: id,
      title: title ?? this.title,
      calories: calories ?? this.calories,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      isPro: isPro ?? this.isPro,
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    calories,
    durationMinutes,
    isPro,
    imageUrl,
    isFavorite,
  ];
}

class GymDetailsEntity extends Equatable {
  final String id;
  final String name;
  final String location;
  final String heroImageUrl;
  final double rating;
  final int reviewCount;
  final String description;
  final List<String> amenities;
  final String formattedPrice;
  final String reserveLabel;
  final bool reserveEnabled;
  final bool isFavorite;

  const GymDetailsEntity({
    required this.id,
    required this.name,
    required this.location,
    required this.heroImageUrl,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.amenities,
    required this.formattedPrice,
    required this.reserveLabel,
    required this.reserveEnabled,
    this.isFavorite = false,
  });

  GymDetailsEntity copyWith({bool? isFavorite}) {
    return GymDetailsEntity(
      id: id,
      name: name,
      location: location,
      heroImageUrl: heroImageUrl,
      rating: rating,
      reviewCount: reviewCount,
      description: description,
      amenities: amenities,
      formattedPrice: formattedPrice,
      reserveLabel: reserveLabel,
      reserveEnabled: reserveEnabled,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    location,
    heroImageUrl,
    rating,
    reviewCount,
    description,
    amenities,
    formattedPrice,
    reserveLabel,
    reserveEnabled,
    isFavorite,
  ];
}