import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/dashboard/stats_card.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';
import '../production/milk_production_screen.dart';
import '../production/egg_production_screen.dart';

class EmployeeDashboard extends StatelessWidget {
  const EmployeeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'หน้าหลักพนักงาน'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            Consumer<AuthProvider>(
              builder: (context, authProvider, child) {
                final user = authProvider.currentUser;
                if (user == null) return const SizedBox.shrink();
                
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: AppColors.secondary,
                          child: Text(
                            user.firstName.isNotEmpty ? user.firstName[0] : 'U',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'สวัสดี ${user.fullName}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'พนักงานฟาร์ม',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            
            const SizedBox(height: 24),
            
            // Quick Tasks for Employee
            const Text(
              'งานประจำวัน',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            
            const SizedBox(height: 16),
            
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.2,
              children: [
                StatsCard(
                  title: 'บันทึกน้ำนม',
                  value: '${DateTime.now().day}',
                  icon: Icons.local_drink,
                  color: AppColors.info,
                  subtitle: 'วันที่ ${DateTime.now().day}/${DateTime.now().month}',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MilkProductionScreen()),
                  ),
                ),
                StatsCard(
                  title: 'บันทึกไข่',
                  value: '${DateTime.now().day}',
                  icon: Icons.egg,
                  color: AppColors.warning,
                  subtitle: 'วันที่ ${DateTime.now().day}/${DateTime.now().month}',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const EggProductionScreen()),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Today's Tasks
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.today, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Text(
                          'งานวันนี้ (${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year})',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildTaskItem('บันทึกปริมาณน้ำนมเช้า', Icons.wb_sunny, false),
                    _buildTaskItem('บันทึกจำนวนไข่', Icons.egg_alt, false),
                    _buildTaskItem('บันทึกปริมาณน้ำนมเย็น', Icons.nights_stay, true),
                    _buildTaskItem('ตรวจสุขภาพสัตว์', Icons.health_and_safety, true),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskItem(String title, IconData icon, bool isCompleted) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isCompleted ? AppColors.success : AppColors.textHint,
          ),
          const SizedBox(width: 12),
          Icon(icon, color: AppColors.textSecondary, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: isCompleted ? AppColors.textSecondary : AppColors.textPrimary,
                decoration: isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}