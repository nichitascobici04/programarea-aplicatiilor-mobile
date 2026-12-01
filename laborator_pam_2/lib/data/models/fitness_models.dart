import '../../domain/entities/fitness_entities.dart';

class FitnessDashboardModel extends FitnessDashboardEntity {
  const FitnessDashboardModel({
    required super.header,
    required super.challenge,
    required super.featuredPlans,
    required super.filters,
    required super.programs,
    required super.gymDetails,
  });

  factory FitnessDashboardModel.fromJson(Map<String, dynamic> json) {
    final homePage = json['fitnessHomePage'] as Map<String, dynamic>;
    final headerJson = homePage['header'] as Map<String, dynamic>;
    final notifJson = headerJson['notification'] as Map<String, dynamic>;
    final challengeJson = homePage['todaysChallenge'] as Map<String, dynamic>;
    final featuredJson = homePage['featuredPlans'] as List<dynamic>;
    final workoutProgramsJson =
    homePage['workoutPrograms'] as Map<String, dynamic>;
    final filtersJson = workoutProgramsJson['filters'] as List<dynamic>;
    final itemsJson = workoutProgramsJson['items'] as List<dynamic>;

    final gymPage = json['fitnessGymDetailsPage'] as Map<String, dynamic>;
    final gymJson = gymPage['gym'] as Map<String, dynamic>;
    final pricingJson = gymJson['pricing'] as Map<String, dynamic>;
    final amenitiesJson = gymJson['amenities'] as List<dynamic>;
    final actionsJson = gymPage['actions'] as Map<String, dynamic>;
    final reserveJson = actionsJson['reserve'] as Map<String, dynamic>;

    return FitnessDashboardModel(
      header: HeaderEntity(
        date: headerJson['date'] as String,
        greeting: headerJson['greeting'] as String,
        hasUnreadNotifications: notifJson['hasUnread'] as bool? ?? false,
      ),
      challenge: ChallengeEntity(
        title: challengeJson['title'] as String,
        activity: challengeJson['activity'] as String,
        completed: challengeJson['completed'] as int,
        total: challengeJson['total'] as int,
        progress: (challengeJson['progress'] as num).toDouble(),
      ),
      featuredPlans: featuredJson
          .map((e) => FeaturedPlanModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      filters: filtersJson
          .map((e) => FilterModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      programs: itemsJson
          .map((e) => WorkoutProgramModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      gymDetails: GymDetailsEntity(
        id: gymJson['id'] as String,
        name: gymJson['name'] as String,
        location: gymJson['location'] as String,
        heroImageUrl: gymJson['heroImageUrl'] as String,
        rating: (gymJson['rating'] as num).toDouble(),
        reviewCount: gymJson['reviewCount'] as int,
        description: gymJson['description'] as String,
        amenities: amenitiesJson
            .map((a) => (a as Map<String, dynamic>)['name'] as String)
            .toList(),
        formattedPrice: pricingJson['formatted'] as String,
        reserveLabel: reserveJson['label'] as String? ?? 'Reserve',
        reserveEnabled: reserveJson['enabled'] as bool? ?? true,
        isFavorite: gymJson['isFavorite'] as bool? ?? false,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fitnessHomePage': {
        'header': {
          'date': header.date,
          'greeting': header.greeting,
          'notification': {
            'hasUnread': header.hasUnreadNotifications,
          },
        },
        'todaysChallenge': {
          'title': challenge.title,
          'activity': challenge.activity,
          'completed': challenge.completed,
          'total': challenge.total,
          'progress': challenge.progress,
        },
        'featuredPlans': featuredPlans
            .map((e) => FeaturedPlanModel.fromEntity(e).toJson())
            .toList(),
        'workoutPrograms': {
          'filters': filters
              .map((f) => {
            'id': f.id,
            'name': f.name,
            'selected': f.selected,
          })
              .toList(),
          'items': programs
              .map((p) => WorkoutProgramModel.fromEntity(p).toJson())
              .toList(),
        },
      },
      'fitnessGymDetailsPage': {
        'gym': {
          'id': gymDetails.id,
          'name': gymDetails.name,
          'location': gymDetails.location,
          'heroImageUrl': gymDetails.heroImageUrl,
          'rating': gymDetails.rating,
          'reviewCount': gymDetails.reviewCount,
          'description': gymDetails.description,
          'isFavorite': gymDetails.isFavorite,
          'amenities': gymDetails.amenities
              .map((name) => {'id': name.toLowerCase(), 'name': name})
              .toList(),
          'pricing': {
            'formatted': gymDetails.formattedPrice,
          },
        },
        'actions': {
          'reserve': {
            'label': gymDetails.reserveLabel,
            'enabled': gymDetails.reserveEnabled,
          },
        },
      },
    };
  }
}

class FeaturedPlanModel extends FeaturedPlanEntity {
  const FeaturedPlanModel({
    required super.id,
    required super.title,
    required super.duration,
    required super.frequency,
    required super.actionLabel,
    required super.imageUrl,
  });

  factory FeaturedPlanModel.fromEntity(FeaturedPlanEntity entity) {
    return FeaturedPlanModel(
      id: entity.id,
      title: entity.title,
      duration: entity.duration,
      frequency: entity.frequency,
      actionLabel: entity.actionLabel,
      imageUrl: entity.imageUrl,
    );
  }

  factory FeaturedPlanModel.fromJson(Map<String, dynamic> json) {
    return FeaturedPlanModel(
      id: json['id'] as String,
      title: json['title'] as String,
      duration: json['duration'] as String,
      frequency: json['frequency'] as String,
      actionLabel: json['actionLabel'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'duration': duration,
      'frequency': frequency,
      'actionLabel': actionLabel,
      'imageUrl': imageUrl,
    };
  }
}

class FilterModel extends FilterEntity {
  const FilterModel({
    required super.id,
    required super.name,
    required super.selected,
  });

  factory FilterModel.fromJson(Map<String, dynamic> json) {
    return FilterModel(
      id: json['id'] as String,
      name: json['name'] as String,
      selected: json['selected'] as bool? ?? false,
    );
  }
}

class WorkoutProgramModel extends WorkoutProgramEntity {
  const WorkoutProgramModel({
    required super.id,
    required super.title,
    required super.calories,
    required super.durationMinutes,
    required super.isPro,
    required super.imageUrl,
    super.isFavorite = false,
  });

  factory WorkoutProgramModel.fromEntity(WorkoutProgramEntity entity) {
    return WorkoutProgramModel(
      id: entity.id,
      title: entity.title,
      calories: entity.calories,
      durationMinutes: entity.durationMinutes,
      isPro: entity.isPro,
      imageUrl: entity.imageUrl,
      isFavorite: entity.isFavorite,
    );
  }

  factory WorkoutProgramModel.fromJson(Map<String, dynamic> json) {
    return WorkoutProgramModel(
      id: json['id']?.toString() ?? 'wp_remote',
      title: json['title'] as String? ?? 'Workout Session',
      calories: (json['calories'] as num?)?.toInt() ?? 200,
      durationMinutes: (json['durationMinutes'] as num?)?.toInt() ?? 45,
      isPro: json['isPro'] as bool? ?? false,
      imageUrl: json['imageUrl'] as String? ??
          'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=600&q=85',
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'calories': calories,
      'durationMinutes': durationMinutes,
      'isPro': isPro,
      'imageUrl': imageUrl,
      'isFavorite': isFavorite,
    };
  }
}