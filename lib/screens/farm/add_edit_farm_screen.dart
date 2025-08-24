import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import '../../providers/farm_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/custom_text_field.dart';
import '../../widgets/common/custom_button.dart';
import '../../core/constants/colors.dart';
import '../../core/utils/validators.dart';
import '../../models/farm.dart';

class AddEditFarmScreen extends StatefulWidget {
  final Farm? farm;

  const AddEditFarmScreen({super.key, this.farm});

  @override
  State<AddEditFarmScreen> createState() => _AddEditFarmScreenState();
}

class _AddEditFarmScreenState extends State<AddEditFarmScreen> {
  final _formKey = GlobalKey<FormState>();
  final _farmNameController = TextEditingController();
  final _addressNoController = TextEditingController();
  final _villageNameController = TextEditingController();
  final _mooController = TextEditingController();
  final _tambonController = TextEditingController();
  final _amphoeController = TextEditingController();
  final _provinceController = TextEditingController();
  final _farmSizeController = TextEditingController(); // ใช้สำหรับ totalArea

  double? _latitude;
  double? _longitude;
  bool _isGettingLocation = false;

  @override
  void initState() {
    super.initState();
    if (widget.farm != null) {
      _populateFields();
    }
  }

  void _populateFields() {
    final farm = widget.farm!;
    _farmNameController.text = farm.farmName;
    _addressNoController.text = farm.addressNo;
    _villageNameController.text = farm.villageName;
    _mooController.text = farm.moo?.toString() ?? '';
    _tambonController.text = farm.tambon;
    _amphoeController.text = farm.amphoe;
    _provinceController.text = farm.province;
    _farmSizeController.text = farm.totalArea.toString(); // เปลี่ยนจาก farmSize เป็น totalArea
    _latitude = farm.latitude;
    _longitude = farm.longitude;
  }

  @override
  void dispose() {
    _farmNameController.dispose();
    _addressNoController.dispose();
    _villageNameController.dispose();
    _mooController.dispose();
    _tambonController.dispose();
    _amphoeController.dispose();
    _provinceController.dispose();
    _farmSizeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.farm != null;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: isEditing ? 'แก้ไขฟาร์ม' : 'เพิ่มฟาร์มใหม่',
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Farm Basic Information
              _buildSectionHeader('ข้อมูลพื้นฐาน'),
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _farmNameController,
                labelText: 'ชื่อฟาร์ม',
                prefixIcon: Icons.agriculture,
                validator: Validators.required,
              ),
              
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _farmSizeController,
                labelText: 'ขนาดฟาร์ม (ไร่)',
                prefixIcon: Icons.straighten,
                keyboardType: TextInputType.number,
                validator: Validators.positiveNumber,
              ),
              
              const SizedBox(height: 24),
              
              // Address Information
              _buildSectionHeader('ที่อยู่'),
              const SizedBox(height: 16),
              
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomTextField(
                      controller: _addressNoController,
                      labelText: 'เลขที่',
                      validator: Validators.required,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 1,
                    child: CustomTextField(
                      controller: _mooController,
                      labelText: 'หมู่',
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        // ทำให้ moo เป็น optional
                        if (value != null && value.isNotEmpty && int.tryParse(value) == null) {
                          return 'กรุณาใส่ตัวเลขเท่านั้น';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _villageNameController,
                labelText: 'ชื่อหมู่บ้าน',
                validator: Validators.required,
              ),
              
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _tambonController,
                labelText: 'ตำบล',
                validator: Validators.required,
              ),
              
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _amphoeController,
                labelText: 'อำเภอ',
                validator: Validators.required,
              ),
              
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _provinceController,
                labelText: 'จังหวัด',
                validator: Validators.required,
              ),
              
              const SizedBox(height: 24),
              
              // GPS Location
              _buildSectionHeader('ตำแหน่ง GPS'),
              const SizedBox(height: 16),
              
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.textHint),
                ),
                child: Column(
                  children: [
                    if (_latitude != null && _longitude != null) ...[
                      Row(
                        children: [
                          const Icon(Icons.gps_fixed, color: AppColors.success),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'ละติจูด: ${_latitude!.toStringAsFixed(6)}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                                Text(
                                  'ลองติจูด: ${_longitude!.toStringAsFixed(6)}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                    CustomButton(
                      text: _latitude != null && _longitude != null 
                          ? 'อัปเดตตำแหน่ง GPS' 
                          : 'รับตำแหน่ง GPS',
                      icon: Icons.my_location,
                      onPressed: _isGettingLocation ? null : _getCurrentLocation,
                      isLoading: _isGettingLocation,
                      backgroundColor: _latitude != null && _longitude != null 
                          ? AppColors.secondary
                          : AppColors.primary,
                    ),
                    if (_latitude == null || _longitude == null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          'ตำแหน่ง GPS จะช่วยในการระบุตำแหน่งฟาร์มอย่างแม่นยำ',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Save Button
              Consumer<FarmProvider>(
                builder: (context, farmProvider, child) {
                  return CustomButton(
                    text: isEditing ? 'บันทึกการแก้ไข' : 'เพิ่มฟาร์ม',
                    onPressed: farmProvider.isLoading ? null : _saveFarm,
                    isLoading: farmProvider.isLoading,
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

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isGettingLocation = true;
    });

    try {
      // Check location permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permission denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permission permanently denied');
      }

      // Get current position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('รับตำแหน่ง GPS สำเร็จ'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('ไม่สามารถรับตำแหน่ง GPS ได้: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      setState(() {
        _isGettingLocation = false;
      });
    }
  }

  Future<void> _saveFarm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final farmProvider = Provider.of<FarmProvider>(context, listen: false);

    // แก้ไข: ใช้ farmerId แทน ownerId และ totalArea แทน farmSize
    final farm = Farm(
      id: widget.farm?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      farmerId: authProvider.currentUser!.id, // เปลี่ยนจาก ownerId
      farmName: _farmNameController.text.trim(),
      addressNo: _addressNoController.text.trim(),
      villageName: _villageNameController.text.trim(),
      moo: _mooController.text.trim().isNotEmpty ? int.parse(_mooController.text.trim()) : null,
      tambon: _tambonController.text.trim(),
      amphoe: _amphoeController.text.trim(),
      province: _provinceController.text.trim(),
      latitude: _latitude,
      longitude: _longitude,
      totalArea: double.parse(_farmSizeController.text.trim()), // เปลี่ยนจาก farmSize
      farmType: 'mixed', // ค่าเริ่มต้น หรือเพิ่ม dropdown เพื่อให้เลือก
      createdAt: widget.farm?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
      isActive: widget.farm?.isActive ?? true,
    );

    final success = await farmProvider.addFarm(farm);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.farm != null ? 'แก้ไขฟาร์มสำเร็จ' : 'เพิ่มฟาร์มสำเร็จ'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context);
    } else if (mounted && farmProvider.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(farmProvider.errorMessage!),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }
}