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
import '../../models/milk_production.dart';

class MilkProductionScreen extends StatefulWidget {
  const MilkProductionScreen({super.key});

  @override
  State<MilkProductionScreen> createState() => _MilkProductionScreenState();
}

class _MilkProductionScreenState extends State<MilkProductionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _morningMilkController = TextEditingController();
  final _eveningMilkController = TextEditingController();
  final _notesController = TextEditingController();

  List<Livestock> _dairyCattle = [];
  Livestock? _selectedLivestock;
  DateTime _selectedDate = DateTime.now();
  String _milkQuality = 'Good';
  bool _isLoading = false;

  final GoogleSheetsService _sheetsService = GoogleSheetsService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadDairyCattle();
    });
  }

  void _loadDairyCattle() {
    try {
      final livestockProvider = Provider.of<LivestockProvider>(context, listen: false);
      final cattle = livestockProvider.getLivestockByType(AnimalType.DAIRY_CATTLE);
      setState(() {
        _dairyCattle = cattle;
        // Reset selected livestock if it's no longer in the list
        if (_selectedLivestock != null && 
            !_dairyCattle.any((c) => c.id == _selectedLivestock!.id)) {
          _selectedLivestock = null;
        }
      });
    } catch (e) {
      print('Error loading dairy cattle: $e');
      // Show error to user
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('เกิดข้อผิดพลาดในการโหลดข้อมูลโคนม: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _morningMilkController.dispose();
    _eveningMilkController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'บันทึกผลผลิตน้ำนม'),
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
                    '${_selectedDate.day.toString().padLeft(2, '0')}/${_selectedDate.month.toString().padLeft(2, '0')}/${_selectedDate.year + 543}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _selectDate,
                ),
              ),

              const SizedBox(height: 16),

              // Livestock Selection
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
                          const Icon(Icons.pets, color: AppColors.primary),
                          const SizedBox(width: 8),
                          const Text(
                            'เลือกโคนม',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          // Add refresh button
                          IconButton(
                            icon: const Icon(Icons.refresh, size: 20),
                            onPressed: _loadDairyCattle,
                            tooltip: 'รีเฟรชรายการโคนม',
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (_dairyCattle.isEmpty) ...[
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.warning.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.warning, color: AppColors.warning),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'ยังไม่มีโคนมในระบบ กรุณาเพิ่มโคนมก่อน',
                                  style: TextStyle(color: AppColors.warning),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ] else ...[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.textHint),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<Livestock>(
                              value: _selectedLivestock,
                              isExpanded: true,
                              hint: const Text('เลือกโคนม'),
                              items: _dairyCattle.map((livestock) {
                                return DropdownMenuItem<Livestock>(
                                  value: livestock,
                                  child: Text('${livestock.tagId} - ${livestock.breed}'),
                                );
                              }).toList(),
                              onChanged: (Livestock? value) {
                                setState(() {
                                  _selectedLivestock = value;
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Milk Production Data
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
                          Icon(Icons.local_drink, color: AppColors.info),
                          SizedBox(width: 8),
                          Text(
                            'ปริมาณน้ำนม (ลิตร)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              controller: _morningMilkController,
                              labelText: 'เช้า',
                              prefixIcon: Icons.wb_sunny,
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                // Only validate if there's a value
                                if (value?.trim().isNotEmpty == true) {
                                  return Validators.positiveNumber(value);
                                }
                                return null;
                              },
                              onChanged: _calculateTotal,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: CustomTextField(
                              controller: _eveningMilkController,
                              labelText: 'เย็น',
                              prefixIcon: Icons.nights_stay,
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                // Only validate if there's a value
                                if (value?.trim().isNotEmpty == true) {
                                  return Validators.positiveNumber(value);
                                }
                                return null;
                              },
                              onChanged: _calculateTotal,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Total Display
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calculate, color: AppColors.primary),
                            const SizedBox(width: 8),
                            const Text(
                              'รวม: ',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${_getTotalMilk().toStringAsFixed(2)} ลิตร',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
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

              // Milk Quality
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
                          Icon(Icons.grade, color: AppColors.secondary),
                          SizedBox(width: 8),
                          Text(
                            'คุณภาพน้ำนม',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.textHint),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _milkQuality,
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(value: 'Excellent', child: Text('ดีเยี่ยม')),
                              DropdownMenuItem(value: 'Good', child: Text('ดี')),
                              DropdownMenuItem(value: 'Fair', child: Text('ปานกลาง')),
                              DropdownMenuItem(value: 'Poor', child: Text('ต่ำ')),
                            ],
                            onChanged: (String? value) {
                              if (value != null) {
                                setState(() {
                                  _milkQuality = value;
                                });
                              }
                            },
                          ),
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
                onPressed: _canSave() ? _saveMilkProduction : null,
                isLoading: _isLoading,
                icon: Icons.save,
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

  double _getTotalMilk() {
    final morning = double.tryParse(_morningMilkController.text.trim()) ?? 0;
    final evening = double.tryParse(_eveningMilkController.text.trim()) ?? 0;
    return morning + evening;
  }

  // Helper method to check if we can save
  bool _canSave() {
    return _selectedLivestock != null && 
           _getTotalMilk() > 0 && 
           !_isLoading;
  }

  Future<void> _saveMilkProduction() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedLivestock == null) {
      _showErrorMessage('กรุณาเลือกโคนม');
      return;
    }

    if (_getTotalMilk() <= 0) {
      _showErrorMessage('กรุณากรอกปริมาณน้ำนม (เช้า หรือ เย็น อย่างน้อย 1 ค่า)');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      if (authProvider.currentUser == null) {
        throw Exception('ไม่พบข้อมูลผู้ใช้งาน กรุณาเข้าสู่ระบบใหม่');
      }

      final milkProduction = MilkProduction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        livestockId: _selectedLivestock!.id,
        farmId: _selectedLivestock!.farmId,
        recordDate: _selectedDate,
        morningMilk: double.tryParse(_morningMilkController.text.trim()) ?? 0,
        eveningMilk: double.tryParse(_eveningMilkController.text.trim()) ?? 0,
        totalMilk: _getTotalMilk(),
        milkQuality: _milkQuality,
        notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
        recordedBy: authProvider.currentUser!.id,
        createdAt: DateTime.now(),
      );

      await _sheetsService.addMilkProduction(milkProduction.toJson());

      if (mounted) {
        _showSuccessMessage('บันทึกข้อมูลผลผลิตน้ำนมสำเร็จ');
        Navigator.pop(context, true); // Return true to indicate success
      }
    } catch (e) {
      if (mounted) {
        _showErrorMessage('เกิดข้อผิดพลาด: $e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}