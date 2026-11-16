import 'package:equatable/equatable.dart';

class FitnessAppData extends Equatable {
  final FitnessHomePageData homePage;
  final FitnessGymDetailsData gymDetailsPage;

  const FitnessAppData({
    required this.homePage,
    required this.gymDetailsPage,
  });

  factory FitnessAppData.fromJson(Map<String, dynamic> json) {
    return FitnessAppData(
      homePage: FitnessHomePageData.fromJson(
        json['fitnessHomePage'] as Map<String, dynamic>,
      ),
      gymDetailsPage: FitnessGymDetailsData.fromJson(
        json['fitnessGymDetailsPage'] as Map<String, dynamic>,
      ),
    );
  }

  FitnessAppData copyWith({
    FitnessHomePageData? homePage,
    FitnessGymDetailsData? gymDetailsPage,
  }) {
    return FitnessAppData(
      homePage: homePage ?? this.homePage,
      gymDetailsPage: gymDetailsPage ?? this.gymDetailsPage,
    );
  }

  @override
  List<Object?> get props => [homePage, gymDetailsPage];
}

class FitnessHomePageData extends Equatable {
  final HeaderData header;
  final TodaysChallengeData todaysChallenge;
  final List<FeaturedPlanItem> featuredPlans;
  final WorkoutProgramsData workoutPrograms;

  const FitnessHomePageData({
    required this.header,
    required this.todaysChallenge,
    required this.featuredPlans,
    required this.workoutPrograms,
  });

  factory FitnessHomePageData.fromJson(Map<String, dynamic> json) {
    return FitnessHomePageData(
      header: HeaderData.fromJson(json['header'] as Map<String, dynamic>),
      todaysChallenge: TodaysChallengeData.fromJson(
        json['todaysChallenge'] as Map<String, dynamic>,
      ),
      featuredPlans: (json['featuredPlans'] as List<dynamic>)
          .map((e) => FeaturedPlanItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      workoutPrograms: WorkoutProgramsData.fromJson(
        json['workoutPrograms'] as Map<String, dynamic>,
      ),
    );
  }

  FitnessHomePageData copyWith({
    WorkoutProgramsData? workoutPrograms,
  }) {
    return FitnessHomePageData(
      header: header,
      todaysChallenge: todaysChallenge,
      featuredPlans: featuredPlans,
      workoutPrograms: workoutPrograms ?? this.workoutPrograms,
    );
  }

  @override
  List<Object?> get props => [
    header,
    todaysChallenge,
    featuredPlans,
    workoutPrograms,
  ];
}

class HeaderData extends Equatable {
  final String date;
  final String greeting;
  final bool hasUnread;

  const HeaderData({
    required this.date,
    required this.greeting,
    required this.hasUnread,
  });

  factory HeaderData.fromJson(Map<String, dynamic> json) {
    final notification = json['notification'] as Map<String, dynamic>;
    return HeaderData(
      date: json['date'] as String,
      greeting: json['greeting'] as String,
      hasUnread: notification['hasUnread'] as bool,
    );
  }

  @override
  List<Object?> get props => [date, greeting, hasUnread];
}

class TodaysChallengeData extends Equatable {
  final String title;
  final String activity;
  final int completed;
  final int total;
  final double progress;

  const TodaysChallengeData({
    required this.title,
    required this.activity,
    required this.completed,
    required this.total,
    required this.progress,
  });

  factory TodaysChallengeData.fromJson(Map<String, dynamic> json) {
    return TodaysChallengeData(
      title: json['title'] as String,
      activity: json['activity'] as String,
      completed: json['completed'] as int,
      total: json['total'] as int,
      progress: (json['progress'] as num).toDouble(),
    );
  }

  @override
  List<Object?> get props => [title, activity, completed, total, progress];
}

class FeaturedPlanItem extends Equatable {
  final String id;
  final String title;
  final String duration;
  final String frequency;
  final String actionLabel;
  final String imageUrl;

  const FeaturedPlanItem({
    required this.id,
    required this.title,
    required this.duration,
    required this.frequency,
    required this.actionLabel,
    required this.imageUrl,
  });

  factory FeaturedPlanItem.fromJson(Map<String, dynamic> json) {
    return FeaturedPlanItem(
      id: json['id'] as String,
      title: json['title'] as String,
      duration: json['duration'] as String,
      frequency: json['frequency'] as String,
      actionLabel: json['actionLabel'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }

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

class WorkoutProgramsData extends Equatable {
  final List<FilterOptionItem> filters;
  final List<WorkoutProgramItem> items;

  const WorkoutProgramsData({
    required this.filters,
    required this.items,
  });

  factory WorkoutProgramsData.fromJson(Map<String, dynamic> json) {
    return WorkoutProgramsData(
      filters: (json['filters'] as List<dynamic>)
          .map((e) => FilterOptionItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      items: (json['items'] as List<dynamic>)
          .map((e) => WorkoutProgramItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  WorkoutProgramsData copyWith({
    List<WorkoutProgramItem>? items,
  }) {
    return WorkoutProgramsData(
      filters: filters,
      items: items ?? this.items,
    );
  }

  @override
  List<Object?> get props => [filters, items];
}

class FilterOptionItem extends Equatable {
  final String id;
  final String name;
  final bool selected;

  const FilterOptionItem({
    required this.id,
    required this.name,
    required this.selected,
  });

  factory FilterOptionItem.fromJson(Map<String, dynamic> json) {
    return FilterOptionItem(
      id: json['id'] as String,
      name: json['name'] as String,
      selected: json['selected'] as bool,
    );
  }

  @override
  List<Object?> get props => [id, name, selected];
}

class WorkoutProgramItem extends Equatable {
  final String id;
  final String title;
  final int calories;
  final int durationMinutes;
  final bool isPro;
  final String imageUrl;
  final bool isFavorite;

  const WorkoutProgramItem({
    required this.id,
    required this.title,
    required this.calories,
    required this.durationMinutes,
    required this.isPro,
    required this.imageUrl,
    this.isFavorite = false,
  });

  /// Deductie categorie pentru potrivirea cu lista `filters` din JSON
  String get inferredFilterId {
    final lower = title.toLowerCase();
    if (lower.contains('yoga')) return 'yoga';
    if (lower.contains('cardio')) return 'cardio';
    if (lower.contains('pilates')) return 'pilates';
    if (lower.contains('arm') || lower.contains('boxing')) return 'boxing';
    return 'all';
  }

  factory WorkoutProgramItem.fromJson(Map<String, dynamic> json) {
    return WorkoutProgramItem(
      id: json['id'] as String,
      title: json['title'] as String,
      calories: json['calories'] as int,
      durationMinutes: json['durationMinutes'] as int,
      isPro: json['isPro'] as bool,
      imageUrl: json['imageUrl'] as String,
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }

  WorkoutProgramItem copyWith({
    bool? isFavorite,
  }) {
    return WorkoutProgramItem(
      id: id,
      title: title,
      calories: calories,
      durationMinutes: durationMinutes,
      isPro: isPro,
      imageUrl: imageUrl,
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

class FitnessGymDetailsData extends Equatable {
  final GymDetailsModel gym;
  final String reserveLabel;
  final bool reserveEnabled;

  const FitnessGymDetailsData({
    required this.gym,
    required this.reserveLabel,
    required this.reserveEnabled,
  });

  factory FitnessGymDetailsData.fromJson(Map<String, dynamic> json) {
    final actions = json['actions'] as Map<String, dynamic>;
    final reserve = actions['reserve'] as Map<String, dynamic>;

    return FitnessGymDetailsData(
      gym: GymDetailsModel.fromJson(json['gym'] as Map<String, dynamic>),
      reserveLabel: reserve['label'] as String,
      reserveEnabled: reserve['enabled'] as bool,
    );
  }

  FitnessGymDetailsData copyWith({
    GymDetailsModel? gym,
  }) {
    return FitnessGymDetailsData(
      gym: gym ?? this.gym,
      reserveLabel: reserveLabel,
      reserveEnabled: reserveEnabled,
    );
  }

  @override
  List<Object?> get props => [gym, reserveLabel, reserveEnabled];
}

class GymDetailsModel extends Equatable {
  final String id;
  final String name;
  final String location;
  final String heroImageUrl;
  final double rating;
  final int reviewCount;
  final String description;
  final bool descriptionExpanded;
  final List<AmenityItem> amenities;
  final String formattedPrice;
  final bool isFavorite;

  const GymDetailsModel({
    required this.id,
    required this.name,
    required this.location,
    required this.heroImageUrl,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.descriptionExpanded,
    required this.amenities,
    required this.formattedPrice,
    this.isFavorite = false,
  });

  factory GymDetailsModel.fromJson(Map<String, dynamic> json) {
    final pricing = json['pricing'] as Map<String, dynamic>;

    return GymDetailsModel(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      heroImageUrl: json['heroImageUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      description: json['description'] as String,
      descriptionExpanded: json['descriptionExpanded'] as bool,
      amenities: (json['amenities'] as List<dynamic>)
          .map((e) => AmenityItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      formattedPrice: pricing['formatted'] as String,
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }

  GymDetailsModel copyWith({
    bool? isFavorite,
  }) {
    return GymDetailsModel(
      id: id,
      name: name,
      location: location,
      heroImageUrl: heroImageUrl,
      rating: rating,
      reviewCount: reviewCount,
      description: description,
      descriptionExpanded: descriptionExpanded,
      amenities: amenities,
      formattedPrice: formattedPrice,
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
    descriptionExpanded,
    amenities,
    formattedPrice,
    isFavorite,
  ];
}

class AmenityItem extends Equatable {
  final String id;
  final String name;

  const AmenityItem({
    required this.id,
    required this.name,
  });

  factory AmenityItem.fromJson(Map<String, dynamic> json) {
    return AmenityItem(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  @override
  List<Object?> get props => [id, name];
}