class Farm {
  final String id;
  final String farmerId; // FK to Farmer
  final String farmName;
  final String addressNo;
  final String villageName;
  final int? moo;
  final String tambon;
  final String amphoe;
  final String province;
  final double? latitude;
  final double? longitude;
  final double totalArea; // เนื้ที่รวม (ไร่)
  final String farmType; // ประเภทฟาร์ม
  final bool hasElectricity;
  final bool hasWaterSource;
  final String? waterSourceType;
  final String? notes;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isActive;

  // ข้อมูลการติดต่อฟาร์ม
  final String? phoneNumber;
  final String? email;
  
  // สถานะการตรวจสอบ
  final bool isVerified;
  final String? verifiedBy; // เจ้าหน้าที่ที่ตรวจสอบ
  final DateTime? verifiedAt;

  Farm({
    required this.id,
    required this.farmerId,
    required this.farmName,
    required this.addressNo,
    required this.villageName,
    this.moo,
    required this.tambon,
    required this.amphoe,
    required this.province,
    this.latitude,
    this.longitude,
    required this.totalArea,
    required this.farmType,
    this.hasElectricity = false,
    this.hasWaterSource = false,
    this.waterSourceType,
    this.notes,
    required this.createdAt,
    this.updatedAt,
    this.isActive = true,
    this.phoneNumber,
    this.email,
    this.isVerified = false,
    this.verifiedBy,
    this.verifiedAt,
  });

  factory Farm.fromJson(Map<String, dynamic> json) {
    return Farm(
      id: json['id']?.toString() ?? '',
      farmerId: json['farmerId']?.toString() ?? '',
      farmName: json['farmName']?.toString() ?? '',
      addressNo: json['addressNo']?.toString() ?? '',
      villageName: json['villageName']?.toString() ?? '',
      moo: json['moo'] != null ? int.tryParse(json['moo'].toString()) : null,
      tambon: json['tambon']?.toString() ?? '',
      amphoe: json['amphoe']?.toString() ?? '',
      province: json['province']?.toString() ?? '',
      latitude: json['latitude'] != null ? double.tryParse(json['latitude'].toString()) : null,
      longitude: json['longitude'] != null ? double.tryParse(json['longitude'].toString()) : null,
      totalArea: double.tryParse(json['totalArea']?.toString() ?? '0') ?? 0.0,
      farmType: json['farmType']?.toString() ?? '',
      hasElectricity: json['hasElectricity'] == true || json['hasElectricity']?.toString().toLowerCase() == 'true',
      hasWaterSource: json['hasWaterSource'] == true || json['hasWaterSource']?.toString().toLowerCase() == 'true',
      waterSourceType: json['waterSourceType']?.toString(),
      notes: json['notes']?.toString(),
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'].toString()) : null,
      isActive: json['isActive'] == true || json['isActive']?.toString().toLowerCase() == 'true',
      phoneNumber: json['phoneNumber']?.toString(),
      email: json['email']?.toString(),
      isVerified: json['isVerified'] == true || json['isVerified']?.toString().toLowerCase() == 'true',
      verifiedBy: json['verifiedBy']?.toString(),
      verifiedAt: json['verifiedAt'] != null ? DateTime.tryParse(json['verifiedAt'].toString()) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'farmerId': farmerId,
      'farmName': farmName,
      'addressNo': addressNo,
      'villageName': villageName,
      'moo': moo,
      'tambon': tambon,
      'amphoe': amphoe,
      'province': province,
      'latitude': latitude,
      'longitude': longitude,
      'totalArea': totalArea,
      'farmType': farmType,
      'hasElectricity': hasElectricity,
      'hasWaterSource': hasWaterSource,
      'waterSourceType': waterSourceType,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'isActive': isActive,
      'phoneNumber': phoneNumber,
      'email': email,
      'isVerified': isVerified,
      'verifiedBy': verifiedBy,
      'verifiedAt': verifiedAt?.toIso8601String(),
    };
  }

  Farm copyWith({
    String? id,
    String? farmerId,
    String? farmName,
    String? addressNo,
    String? villageName,
    int? moo,
    String? tambon,
    String? amphoe,
    String? province,
    double? latitude,
    double? longitude,
    double? totalArea,
    String? farmType,
    bool? hasElectricity,
    bool? hasWaterSource,
    String? waterSourceType,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    String? phoneNumber,
    String? email,
    bool? isVerified,
    String? verifiedBy,
    DateTime? verifiedAt,
  }) {
    return Farm(
      id: id ?? this.id,
      farmerId: farmerId ?? this.farmerId,
      farmName: farmName ?? this.farmName,
      addressNo: addressNo ?? this.addressNo,
      villageName: villageName ?? this.villageName,
      moo: moo ?? this.moo,
      tambon: tambon ?? this.tambon,
      amphoe: amphoe ?? this.amphoe,
      province: province ?? this.province,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      totalArea: totalArea ?? this.totalArea,
      farmType: farmType ?? this.farmType,
      hasElectricity: hasElectricity ?? this.hasElectricity,
      hasWaterSource: hasWaterSource ?? this.hasWaterSource,
      waterSourceType: waterSourceType ?? this.waterSourceType,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      isVerified: isVerified ?? this.isVerified,
      verifiedBy: verifiedBy ?? this.verifiedBy,
      verifiedAt: verifiedAt ?? this.verifiedAt,
    );
  }

  // Helper methods
  String get fullAddress {
    final parts = <String>[
      if (addressNo.isNotEmpty) 'บ้านเลขที่ $addressNo',
      if (villageName.isNotEmpty) villageName,
      if (moo != null) 'หมู่ $moo',
      'ตำบล$tambon',
      'อำเภอ$amphoe',
      'จังหวัด$province',
    ];
    return parts.join(' ');
  }

  String get coordinates {
    if (latitude != null && longitude != null) {
      return '${latitude!.toStringAsFixed(6)}, ${longitude!.toStringAsFixed(6)}';
    }
    return 'ไม่ระบุ';
  }

  String get areaText {
    return '${totalArea.toStringAsFixed(1)} ไร่';
  }
}

// Enum สำหรับประเภทฟาร์ม
enum FarmType {
  beef('โคเนื้อ'),
  dairy('โคนม'),
  buffalo('กระบือ'),
  swine('สุกร'),
  poultry('สัตว์ปีก'),
  goat('แพะ'),
  sheep('แกะ'),
  mixed('ผสม'),
  other('อื่นๆ');

  const FarmType(this.displayName);
  final String displayName;
}

// Enum สำหรับแหล่งน้ำ
enum WaterSourceType {
  well('บ่อน้ำบาดาล'),
  pond('สระน้ำ'),
  canal('คลอง'),
  river('แม่น้ำ'),
  tap('ประปา'),
  rainwater('น้ำฝน'),
  other('อื่นๆ');

  const WaterSourceType(this.displayName);
  final String displayName;
}