import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/livestock_provider.dart';
import '../../providers/farm_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/custom_text_field.dart';
import '../../widgets/common/custom_button.dart';
import '../../core/constants/colors.dart';
import '../../core/utils/validators.dart';
import '../../models/livestock.dart';
import '../../models/farm.dart';
import '../../models/user.dart'; // เพิ่มสำหรับ UserRole

class AddEditLivestockScreen extends StatefulWidget {
  final Livestock? livestock;
  final String? farmId;

  const AddEditLivestockScreen({super.key, this.livestock, this.farmId});

  @override
  State<AddEditLivestockScreen> createState() => _AddEditLivestockScreenState();
}

class _AddEditLivestockScreenState extends State<AddEditLivestockScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tagIdController = TextEditingController();
  final _breedController = TextEditingController();
  final _weightController = TextEditingController();

  Farm? _selectedFarm;
  AnimalType _selectedAnimalType = AnimalType.BEEF_CATTLE;
  Gender _selectedGender = Gender.FEMALE;
  DateTime _birthDate = DateTime.now().subtract(const Duration(days: 30));

  @override
  void initState() {
    super.initState();
    _loadFarms();
    if (widget.livestock != null) {
      _populateFields();
    }
  }

  void _loadFarms() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final farmProvider = Provider.of<FarmProvider>(context, listen: false);
    
    if (authProvider.currentUser != null) {
      final user = authProvider.currentUser!;
      
      // ใช้ loadFarms method ที่มีจริงใน FarmProvider
      if (user.role == UserRole.ADMIN || user.role == UserRole.OFFICER) {
        farmProvider.loadFarms(); // โหลดฟาร์มทั้งหมด (ไม่ส่ง ownerId)
      } else {
        farmProvider.loadFarms(user.id); // โหลดเฉพาะฟาร์มของเกษตรกร (ส่ง ownerId)
      }
    }
  }

  void _populateFields() {
    final livestock = widget.livestock!;
    _tagIdController.text = livestock.tagId ?? ''; // tagId เป็น nullable
    _breedController.text = livestock.breed;
    _weightController.text = livestock.weight?.toString() ?? '';
    _selectedAnimalType = livestock.animalType;
    _selectedGender = livestock.gender;
    _birthDate = livestock.birthDate ?? DateTime.now().subtract(const Duration(days: 30)); // birthDate เป็น nullable
    
    // หาฟาร์มที่ถูกต้องสำหรับการแก้ไข
    final farmProvider = Provider.of<FarmProvider>(context, listen: false);
    try {
      _selectedFarm = farmProvider.farms.firstWhere(
        (farm) => farm.id == livestock.farmId,
      );
    } catch (e) {
      if (farmProvider.farms.isNotEmpty) {
        _selectedFarm = farmProvider.farms.first;
      }
    }
  }

  @override
  void dispose() {
    _tagIdController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.livestock != null;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: isEditing ? 'แก้ไขปศุสัตว์' : 'เพิ่มปศุสัตว์ใหม่',
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Basic Information
              _buildSectionHeader('ข้อมูลพื้นฐาน'),
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _tagIdController,
                labelText: 'รหัสปศุสัตว์/เบอร์หู',
                prefixIcon: Icons.tag,
                validator: Validators.required,
              ),
              
              const SizedBox(height: 16),
              
              // Farm Selection
              Consumer<FarmProvider>(
                builder: (context, farmProvider, child) {
                  if (farmProvider.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  
                  if (farmProvider.farms.isEmpty) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.warning),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.warning, color: AppColors.warning),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'ยังไม่มีฟาร์มในระบบ กรุณาเพิ่มฟาร์มก่อน',
                              style: TextStyle(color: AppColors.warning),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  // Auto-select farm if farmId is provided
                  if (_selectedFarm == null && widget.farmId != null) {
                    try {
                      _selectedFarm = farmProvider.farms.firstWhere(
                        (farm) => farm.id == widget.farmId,
                      );
                    } catch (e) {
                      if (farmProvider.farms.isNotEmpty) {
                        _selectedFarm = farmProvider.farms.first;
                      }
                    }
                  } else if (_selectedFarm == null && farmProvider.farms.isNotEmpty) {
                    _selectedFarm = farmProvider.farms.first;
                  }

                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.textHint),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<Farm>(
                        value: _selectedFarm,
                        isExpanded: true,
                        hint: const Text('เลือกฟาร์ม'),
                        items: farmProvider.farms.map((farm) {
                          return DropdownMenuItem<Farm>(
                            value: farm,
                            child: Text(
                              farm.farmName,
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }).toList(),
                        onChanged: (Farm? value) {
                          setState(() {
                            _selectedFarm = value;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 24),
              
              // Animal Type and Gender
              _buildSectionHeader('ประเภทสัตว์'),
              const SizedBox(height: 16),
              
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.textHint),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<AnimalType>(
                    value: _selectedAnimalType,
                    isExpanded: true,
                    items: AnimalType.values.map((type) {
                      return DropdownMenuItem<AnimalType>(
                        value: type,
                        child: Text(_getAnimalTypeDisplayName(type)),
                      );
                    }).toList(),
                    onChanged: (AnimalType? value) {
                      if (value != null) {
                        setState(() {
                          _selectedAnimalType = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _breedController,
                labelText: 'สายพันธุ์',
                prefixIcon: Icons.pets,
                validator: Validators.required,
              ),
              
              const SizedBox(height: 16),
              
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.textHint),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<Gender>(
                    value: _selectedGender,
                    isExpanded: true,
                    items: Gender.values.map((gender) {
                      return DropdownMenuItem<Gender>(
                        value: gender,
                        child: Text(_getGenderDisplayName(gender)),
                      );
                    }).toList(),
                    onChanged: (Gender? value) {
                      if (value != null) {
                        setState(() {
                          _selectedGender = value;
                        });
                      }
                    },
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Birth Date
              _buildSectionHeader('ข้อมูลเพิ่มเติม'),
              const SizedBox(height: 16),
              
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: ListTile(
                  leading: const Icon(Icons.cake, color: AppColors.primary),
                  title: const Text('วันเกิด'),
                  subtitle: Text(
                    _formatDate(_birthDate),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _selectBirthDate,
                ),
              ),
              
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _weightController,
                labelText: 'น้ำหนัก (กก.) - ถ้ามี',
                prefixIcon: Icons.monitor_weight,
                keyboardType: TextInputType.number,
                validator: Validators.weight,
              ),
              
              const SizedBox(height: 32),
              
              // Save Button
              Consumer<LivestockProvider>(
                builder: (context, livestockProvider, child) {
                  return CustomButton(
                    text: isEditing ? 'บันทึกการแก้ไข' : 'เพิ่มปศุสัตว์',
                    onPressed: (livestockProvider.isLoading || _selectedFarm == null) 
                        ? null 
                        : _saveLivestock,
                    isLoading: livestockProvider.isLoading,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }

  String _getAnimalTypeDisplayName(AnimalType type) {
    return type.displayName; // ใช้ displayName ที่มีใน enum
  }

  String _getGenderDisplayName(Gender gender) {
    return gender.displayName; // ใช้ displayName ที่มีใน enum
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _selectBirthDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365 * 20)), // 20 years ago
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != _birthDate) {
      setState(() {
        _birthDate = picked;
      });
    }
  }

  Future<void> _saveLivestock() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedFarm == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณาเลือกฟาร์ม'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final livestockProvider = Provider.of<LivestockProvider>(context, listen: false);

    final livestock = Livestock(
      id: widget.livestock?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      farmId: _selectedFarm!.id,
      tagId: _tagIdController.text.trim().isNotEmpty ? _tagIdController.text.trim() : null,
      animalType: _selectedAnimalType,
      breed: _breedController.text.trim(),
      gender: _selectedGender,
      birthDate: _birthDate,
      weight: _weightController.text.trim().isNotEmpty 
          ? double.tryParse(_weightController.text.trim()) 
          : null,
      status: widget.livestock?.status ?? LivestockStatus.ALIVE, // ใช้ status แทน healthStatus
      createdAt: widget.livestock?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
      isActive: widget.livestock?.isActive ?? true,
    );

    final success = await livestockProvider.addLivestock(livestock);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.livestock != null ? 'แก้ไขปศุสัตว์สำเร็จ' : 'เพิ่มปศุสัตว์สำเร็จ'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context);
    } else if (mounted && livestockProvider.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(livestockProvider.errorMessage!),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }
}