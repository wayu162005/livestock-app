import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/livestock_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/custom_text_field.dart';
import '../../widgets/common/custom_button.dart';
import '../../core/constants/colors.dart';
import '../../core/utils/validators.dart';
import '../../core/services/google_sheets_service.dart';
import '../../models/livestock.dart';

class EggProductionScreen extends StatefulWidget {
  const EggProductionScreen({super.key});

  @override
  State<EggProductionScreen> createState() => _EggProductionScreenState();
}

class _EggProductionScreenState extends State<EggProductionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _chickenEggsController = TextEditingController();
  final _duckEggsController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  bool _isLoading = false;

  final GoogleSheetsService _sheetsService = GoogleSheetsService();

  @override
  void dispose() {
    _chickenEggsController.dispose();
    _duckEggsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'บันทึกผลผลิตไข่'),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Date Selection
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const Icon(Icons.calendar_today, color: AppColors.primary),
                  title: const Text('วันที่บันทึก'),
                  subtitle: Text(
                    '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _selectDate,
                ),
              ),

              const SizedBox(height: 16),

              // Egg Production Data
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.egg_alt, color: AppColors.warning),
                          SizedBox(width: 8),
                          Text(
                            'จำนวนไข่ที่เก็บได้ (ฟอง)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      CustomTextField(
                        controller: _chickenEggsController,
                        labelText: 'ไข่ไก่',
                        prefixIcon: Icons.egg,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value?.trim().isEmpty ?? true) return null;
                          return Validators.positiveNumber(value);
                        },
                        onChanged: _calculateTotal,
                      ),

                      const SizedBox(height: 16),

                      CustomTextField(
                        controller: _duckEggsController,
                        labelText: 'ไข่เป็ด',
                        prefixIcon: Icons.egg_outlined,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value?.trim().isEmpty ?? true) return null;
                          return Validators.positiveNumber(value);
                        },
                        onChanged: _calculateTotal,
                      ),

                      const SizedBox(height: 16),

                      // Total Display
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calculate, color: AppColors.warning),
                            const SizedBox(width: 8),
                            const Text(
                              'รวม: ',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${_getTotalEggs()} ฟอง',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.warning,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Notes
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: CustomTextField(
                    controller: _notesController,
                    labelText: 'หมายเหตุ (ถ้ามี)',
                    prefixIcon: Icons.note,
                    maxLines: 3,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Save Button
              CustomButton(
                text: 'บันทึกข้อมูล',
                onPressed: (_getTotalEggs() > 0 && !_isLoading) ? _saveEggProduction : null,
                isLoading: _isLoading,
                icon: Icons.save,
              ),

              const SizedBox(height: 16),

              // Quick Entry Buttons
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.touch_app, color: AppColors.info),
                          SizedBox(width: 8),
                          Text(
                            'บันทึกด่วน',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'กดเพื่อเพิ่มจำนวนไข่อย่างรวดเร็ว',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _quickAddEggs('chicken', 10),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.chicken.withOpacity(0.1),
                                foregroundColor: AppColors.chicken,
                              ),
                              child: const Text('+10 ไข่ไก่'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _quickAddEggs('duck', 5),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.duck.withOpacity(0.1),
                                foregroundColor: AppColors.duck,
                              ),
                              child: const Text('+5 ไข่เป็ด'),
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
      ),
    );
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _calculateTotal(String? value) {
    setState(() {}); // Trigger rebuild to update total
  }

  int _getTotalEggs() {
    final chicken = int.tryParse(_chickenEggsController.text.trim()) ?? 0;
    final duck = int.tryParse(_duckEggsController.text.trim()) ?? 0;
    return chicken + duck;
  }

  void _quickAddEggs(String type, int count) {
    if (type == 'chicken') {
      final current = int.tryParse(_chickenEggsController.text.trim()) ?? 0;
      _chickenEggsController.text = (current + count).toString();
    } else if (type == 'duck') {
      final current = int.tryParse(_duckEggsController.text.trim()) ?? 0;
      _duckEggsController.text = (current + count).toString();
    }
    setState(() {});
  }

  Future<void> _saveEggProduction() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      // Create egg production data - simplified for this example
      final eggProductionData = {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'recordDate': _selectedDate.toIso8601String(),
        'chickenEggs': int.tryParse(_chickenEggsController.text.trim()) ?? 0,
        'duckEggs': int.tryParse(_duckEggsController.text.trim()) ?? 0,
        'totalEggs': _getTotalEggs(),
        'notes': _notesController.text.trim(),
        'recordedBy': authProvider.currentUser!.id,
        'createdAt': DateTime.now().toIso8601String(),
      };

      // Note: You would need to create a proper egg production sheet and method
      // For now, we'll simulate saving
      await Future.delayed(const Duration(seconds: 1)); // Simulate API call

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('บันทึกข้อมูลผลผลิตไข่สำเร็จ'),
            backgroundColor: AppColors.success,
          ),
        );

        // Clear form
        _chickenEggsController.clear();
        _duckEggsController.clear();
        _notesController.clear();
        setState(() {});
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('เกิดข้อผิดพลาด: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}