import 'package:flutter/material.dart';
import '../../models/livestock.dart';
import '../../core/constants/colors.dart';

class LivestockCard extends StatelessWidget {
  final Livestock livestock;
  final VoidCallback? onTap;

  const LivestockCard({
    super.key,
    required this.livestock,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _getAnimalTypeColor().withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      livestock.animalType.emoji,
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              livestock.tagId ?? 'ไม่ระบุ',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: livestock.gender == Gender.MALE 
                                    ? Colors.blue.withOpacity(0.1)
                                    : Colors.pink.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                livestock.gender.displayName,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: livestock.gender == Gender.MALE 
                                      ? Colors.blue[700]
                                      : Colors.pink[700],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${livestock.animalType.displayName} • ${livestock.breed}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey[400],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(
                    Icons.cake,
                    size: 16,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    livestock.ageDisplay,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    _getStatusIcon(),
                    size: 16,
                    color: _getStatusColor(),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    livestock.status.displayName,
                    style: TextStyle(
                      fontSize: 14,
                      color: _getStatusColor(),
                    ),
                  ),
                ],
              ),
              if (livestock.weight != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.monitor_weight,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'น้ำหนัก ${livestock.weight!.toStringAsFixed(1)} กก.',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getAnimalTypeColor() {
    switch (livestock.animalType) {
      case AnimalType.BEEF_CATTLE:
      case AnimalType.DAIRY_CATTLE:
        return const Color(0xFF8B4513); // Brown for cattle
      case AnimalType.BUFFALO:
        return const Color(0xFF4A4A4A); // Dark gray for buffalo
      case AnimalType.SWINE:
        return const Color(0xFFFFB6C1); // Light pink for swine
      case AnimalType.CHICKEN:
        return const Color(0xFFFFA500); // Orange for chicken
      case AnimalType.DUCK:
        return const Color(0xFF4682B4); // Steel blue for duck
      case AnimalType.GOAT:
      case AnimalType.SHEEP:
        return const Color(0xFFDEB887); // Burlywood for goat/sheep
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon() {
    switch (livestock.status) {
      case LivestockStatus.ALIVE:
        return Icons.health_and_safety;
      case LivestockStatus.SOLD:
        return Icons.attach_money;
      case LivestockStatus.DECEASED:
        return Icons.close;
      case LivestockStatus.MISSING:
        return Icons.help_outline;
      case LivestockStatus.QUARANTINE:
        return Icons.warning;
      case LivestockStatus.PREGNANT:
        return Icons.pregnant_woman;
      case LivestockStatus.LACTATING:
        return Icons.water_drop;
      case LivestockStatus.DRY:
        return Icons.dry;
      default:
        return Icons.info;
    }
  }

  Color _getStatusColor() {
    switch (livestock.status) {
      case LivestockStatus.ALIVE:
        return Colors.green;
      case LivestockStatus.SOLD:
        return Colors.blue;
      case LivestockStatus.DECEASED:
        return Colors.red;
      case LivestockStatus.MISSING:
        return Colors.orange;
      case LivestockStatus.QUARANTINE:
        return Colors.amber;
      case LivestockStatus.PREGNANT:
        return Colors.purple;
      case LivestockStatus.LACTATING:
        return Colors.lightBlue;
      case LivestockStatus.DRY:
        return Colors.brown;
      default:
        return Colors.grey;
    }
  }
}