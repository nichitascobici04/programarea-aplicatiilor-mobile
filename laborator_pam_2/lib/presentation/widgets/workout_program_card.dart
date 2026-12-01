import 'package:flutter/material.dart';
import '../../domain/entities/fitness_entities.dart';

class WorkoutProgramCard extends StatelessWidget {
  final WorkoutProgramEntity program;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  const WorkoutProgramCard({
    super.key,
    required this.program,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  program.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey.shade400,
                    child: const Icon(Icons.image_not_supported,
                        color: Colors.white),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x1A000000), Color(0xCC000000)],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 8,
              left: 8,
              child: GestureDetector(
                onTap: onFavoriteToggle,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Color(0x55000000),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    program.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: program.isFavorite
                        ? const Color(0xFFFF3B30)
                        : Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
            if (program.isPro)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0x4DFFFFFF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.workspace_premium,
                          color: Color(0xFF20C766), size: 12),
                      SizedBox(width: 2),
                      Text('Pro',
                          style: TextStyle(color: Colors.white, fontSize: 10)),
                    ],
                  ),
                ),
              ),
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    program.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.local_fire_department,
                          color: Colors.grey, size: 12),
                      const SizedBox(width: 2),
                      Text('${program.calories} kcl',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 10)),
                      const SizedBox(width: 8),
                      const Icon(Icons.access_time,
                          color: Colors.grey, size: 12),
                      const SizedBox(width: 2),
                      Text('${program.durationMinutes} min',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 10)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}