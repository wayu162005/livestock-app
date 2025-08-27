import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/farm_provider.dart';
import '../../providers/livestock_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/dashboard/stats_card.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';
import '../farm/farm_list_screen.dart';
import '../livestock/livestock_list_screen.dart';
import '../production/milk_production_screen.dart';
import '../production/egg_production_screen.dart';
import '../marketplace/marketplace_screen.dart';
import '../finance/finance_overview_screen.dart';

class FarmerDashboard extends StatefulWidget {
  const FarmerDashboard({super.key});

  @override
  State<FarmerDashboard> createState() => _FarmerDashboardState();
}

class _FarmerDashboardState extends State<FarmerDashboard> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final farmProvider = Provider.of<FarmProvider>(context, listen: false);
    final livestockProvider = Provider.of<LivestockProvider>(context, listen: false);

    if (authProvider.currentUser != null) {
      farmProvider.loadFarms(authProvider.currentUser!.id);
      livestockProvider.loadLivestock();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: AppStrings.dashboard),
      body: RefreshIndicator(
        onRefresh: () async {
          _loadData();
        },
        child: SingleChildScrollView(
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
                            backgroundColor: AppColors.primary,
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
                                  'ยินดีต้อนรับสู่ระบบจัดการฟาร์มของคุณ',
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
              
              // Statistics Section
              const Text(
                'สถิติภาพรวม',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              
              const SizedBox(height: 16),
              
              Consumer2<FarmProvider, LivestockProvider>(
                builder: (context, farmProvider, livestockProvider, child) {
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.2,
                    children: [
                      StatsCard(
                        title: 'ฟาร์มของฉัน',
                        value: farmProvider.farms.length.toString(),
                        icon: Icons.agriculture,
                        color: AppColors.primary,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const FarmListScreen()),
                        ),
                      ),
                      StatsCard(
                        title: 'ปศุสัตว์ทั้งหมด',
                        value: livestockProvider.livestock.length.toString(),
                        icon: Icons.pets,
                        color: AppColors.secondary,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const LivestockListScreen()),
                        ),
                      ),
                      StatsCard(
                        title: 'โคนม',
                        value: livestockProvider.getDairyCattleCount().toString(),
                        icon: Icons.local_drink,
                        color: AppColors.info,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const MilkProductionScreen()),
                        ),
                      ),
                      StatsCard(
                        title: 'ไก่ไข่',
                        value: livestockProvider.getEggLayingChickenCount().toString(),
                        icon: Icons.egg,
                        color: AppColors.warning,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const EggProductionScreen()),
                        ),
                      ),
                    ],
                  );
                },
              ),
              
              const SizedBox(height: 24),
              
              // Quick Actions
              const Text(
                'การดำเนินการ',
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
                childAspectRatio: 1.5,
                children: [
                  _buildActionCard(
                    'จัดการฟาร์ม',
                    Icons.agriculture,
                    AppColors.primary,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FarmListScreen()),
                    ),
                  ),
                  _buildActionCard(
                    'จัดการปศุสัตว์',
                    Icons.pets,
                    AppColors.secondary,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LivestockListScreen()),
                    ),
                  ),
                  _buildActionCard(
                    'ตลาดซื้อขาย',
                    Icons.store,
                    AppColors.info,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MarketplaceScreen()),
                    ),
                  ),
                  _buildActionCard(
                    'การเงิน',
                    Icons.account_balance_wallet,
                    AppColors.success,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FinanceOverviewScreen()),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard(String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
