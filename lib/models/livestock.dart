// Livestock Model (ปศุสัตว์)
class Livestock {
  final String id;
  final String farmId; // FK to Farm
  final String? tagId; // เบอร์หู หรือรหัสประจำตัว
  final AnimalType animalType;
  final String breed; // สายพันธุ์
  final Gender gender;
  final DateTime? birthDate;
  final String? fatherId; // FK to Livestock (พ่อพันธุ์)
  final String? motherId; // FK to Livestock (แม่พันธุ์)
  final double? weight; // น้ำหนักตัว (กิโลกรัม)
  final String? color; // สี
  final String? markings; // เครื่องหมายประจำตัว
  final LivestockStatus status;
  final String? notes;
  final List<String>? photos; // URLs of photos
  
  // ข้อมูลสำหรับปศุสัตว์เฉพาะประเภท
  final Map<String, dynamic>? specificData;
  
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isActive;

  Livestock({
    required this.id,
    required this.farmId,
    this.tagId,
    required this.animalType,
    required this.breed,
    required this.gender,
    this.birthDate,
    this.fatherId,
    this.motherId,
    this.weight,
    this.color,
    this.markings,
    this.status = LivestockStatus.ALIVE,
    this.notes,
    this.photos,
    this.specificData,
    required this.createdAt,
    this.updatedAt,
    this.isActive = true,
  });

  factory Livestock.fromJson(Map<String, dynamic> json) {
    List<String>? photosList;
    if (json['photos'] != null) {
      if (json['photos'] is List) {
        photosList = (json['photos'] as List).map((e) => e.toString()).toList();
      } else if (json['photos'] is String) {
        // หากเป็น string ที่แยกด้วย comma
        photosList = json['photos'].toString().split(',').where((s) => s.trim().isNotEmpty).toList();
      }
    }

    return Livestock(
      id: json['id']?.toString() ?? '',
      farmId: json['farmId']?.toString() ?? '',
      tagId: json['tagId']?.toString(),
      animalType: AnimalType.fromString(json['animalType']?.toString() ?? ''),
      breed: json['breed']?.toString() ?? '',
      gender: Gender.fromString(json['gender']?.toString() ?? ''),
      birthDate: json['birthDate'] != null ? DateTime.tryParse(json['birthDate'].toString()) : null,
      fatherId: json['fatherId']?.toString(),
      motherId: json['motherId']?.toString(),
      weight: json['weight'] != null ? double.tryParse(json['weight'].toString()) : null,
      color: json['color']?.toString(),
      markings: json['markings']?.toString(),
      status: LivestockStatus.fromString(json['status']?.toString() ?? ''),
      notes: json['notes']?.toString(),
      photos: photosList,
      specificData: json['specificData'] as Map<String, dynamic>?,
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'].toString()) : null,
      isActive: json['isActive'] == true || json['isActive']?.toString().toLowerCase() == 'true',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'farmId': farmId,
      'tagId': tagId,
      'animalType': animalType.value,
      'breed': breed,
      'gender': gender.value,
      'birthDate': birthDate?.toIso8601String(),
      'fatherId': fatherId,
      'motherId': motherId,
      'weight': weight,
      'color': color,
      'markings': markings,
      'status': status.value,
      'notes': notes,
      'photos': photos?.join(','), // เก็บเป็น comma-separated string
      'specificData': specificData,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'isActive': isActive,
    };
  }

  Livestock copyWith({
    String? id,
    String? farmId,
    String? tagId,
    AnimalType? animalType,
    String? breed,
    Gender? gender,
    DateTime? birthDate,
    String? fatherId,
    String? motherId,
    double? weight,
    String? color,
    String? markings,
    LivestockStatus? status,
    String? notes,
    List<String>? photos,
    Map<String, dynamic>? specificData,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return Livestock(
      id: id ?? this.id,
      farmId: farmId ?? this.farmId,
      tagId: tagId ?? this.tagId,
      animalType: animalType ?? this.animalType,
      breed: breed ?? this.breed,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      fatherId: fatherId ?? this.fatherId,
      motherId: motherId ?? this.motherId,
      weight: weight ?? this.weight,
      color: color ?? this.color,
      markings: markings ?? this.markings,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      photos: photos ?? this.photos,
      specificData: specificData ?? this.specificData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }

  // Helper methods
  int? get ageInDays {
    if (birthDate == null) return null;
    return DateTime.now().difference(birthDate!).inDays;
  }

  int? get ageInMonths {
    if (birthDate == null) return null;
    final now = DateTime.now();
    int months = (now.year - birthDate!.year) * 12 + now.month - birthDate!.month;
    if (now.day < birthDate!.day) {
      months--;
    }
    return months;
  }

  String get displayName {
    if (tagId != null && tagId!.isNotEmpty) {
      return '$tagId (${animalType.displayName})';
    }
    return '${animalType.displayName} #$id';
  }

  String get ageDisplay {
    if (birthDate == null) return 'ไม่ระบุ';
    
    final ageMonths = this.ageInMonths;
    if (ageMonths == null) return 'ไม่ระบุ';
    
    if (ageMonths < 12) {
      return '$ageMonths เดือน';
    } else {
      final years = ageMonths ~/ 12;
      final months = ageMonths % 12;
      if (months == 0) {
        return '$years ปี';
      } else {
        return '$years ปี $months เดือน';
      }
    }
  }
}

// Animal Type Enum ตาม PRD
enum AnimalType {
  BEEF_CATTLE('BEEF_CATTLE', 'โคเนื้อ', '🐂'),
  DAIRY_CATTLE('DAIRY_CATTLE', 'โคนม', '🐄'),
  BUFFALO('BUFFALO', 'กระบือ', '🐃'),
  SWINE('SWINE', 'สุกร', '🐷'),
  CHICKEN('CHICKEN', 'ไก่', '🐔'),
  DUCK('DUCK', 'เป็ด', '🦆'),
  GOAT('GOAT', 'แพะ', '🐐'),
  SHEEP('SHEEP', 'แกะ', '🐑'),
  QUAIL('QUAIL', 'นกกระทา', '🐦'),
  DOG('DOG', 'สุนัข', '🐕'),
  CAT('CAT', 'แมว', '🐱'),
  FISH('FISH', 'ปลา', '🐟'),
  OTHER('OTHER', 'อื่นๆ', '🐾');

  const AnimalType(this.value, this.displayName, this.emoji);
  final String value;
  final String displayName;
  final String emoji;

  static AnimalType fromString(String value) {
    return AnimalType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => AnimalType.OTHER,
    );
  }
}

// Gender Enum
enum Gender {
  MALE('MALE', 'เพศผู้', '♂️'),
  FEMALE('FEMALE', 'เพศเมีย', '♀️'),
  UNKNOWN('UNKNOWN', 'ไม่ระบุ', '❓');

  const Gender(this.value, this.displayName, this.symbol);
  final String value;
  final String displayName;
  final String symbol;

  static Gender fromString(String value) {
    return Gender.values.firstWhere(
      (gender) => gender.value == value,
      orElse: () => Gender.UNKNOWN,
    );
  }
}

// Livestock Status Enum
enum LivestockStatus {
  ALIVE('ALIVE', 'มีชีวิต', '✅'),
  SOLD('SOLD', 'ขายแล้ว', '💰'),
  DECEASED('DECEASED', 'ตายแล้ว', '❌'),
  MISSING('MISSING', 'สูญหาย', '❓'),
  QUARANTINE('QUARANTINE', 'กักกัน', '🚫'),
  PREGNANT('PREGNANT', 'ตั้งท้อง', '🤰'),
  LACTATING('LACTATING', 'ให้นม', '🍼'),
  DRY('DRY', 'แห้งนม', '🚫');

  const LivestockStatus(this.value, this.displayName, this.icon);
  final String value;
  final String displayName;
  final String icon;

  static LivestockStatus fromString(String value) {
    return LivestockStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => LivestockStatus.ALIVE,
    );
  }
}

// Livestock Breed สำหรับแต่ละประเภทสัตว์
class LivestockBreeds {
  // โคเนื้อ
  static const List<String> beefCattleBreeds = [
    'พื้นเมือง',
    'พันธุ์แท้',
    'ลูกผสม',
    'บราห์มัน',
    'ชาร์โรเล',
    'ซิมเมนทาล',
    'แองกัส',
    'เฮียร์ฟอร์ด',
  ];

  // โคนม
  static const List<String> dairyCattleBreeds = [
    'โฮลสไตน์ฟรีเซียน',
    'เจอร์ซีย์',
    'บราวน์สวิส',
    'ลูกผสมโฮลสไตน์',
    'พื้นเมือง',
  ];

  // กระบือ
  static const List<String> buffaloBreeds = [
    'กระบือพื้นเมือง',
    'กระบือนม',
    'มูร์ราห์',
    'สุรติ',
  ];

  // สุกร
  static const List<String> swineBreeds = [
    'สุกรพื้นเมือง',
    'แลนด์เรซ',
    'ลาร์จไวท์',
    'เดอโรค',
    'แฮมป์เชียร์',
    'ดูร็อค',
    'ไฮบริด',
  ];

  // ไก่
  static const List<String> chickenBreeds = [
    'ไก่พื้นเมือง',
    'ไก่เนื้อ (บรอยเลอร์)',
    'ไก่ไข่ (เลเยอร์)',
    'ไก่ลูกผสม',
    'ไก่เก่า',
    'ไก่ชน',
    'ไก่ประดับ',
  ];

  // เป็ด
  static const List<String> duckBreeds = [
    'เป็ดพื้นเมือง',
    'เป็ดเทศ',
    'เป็ดไข่',
    'เป็ดเนื้อ',
    'เป็ดไล่ทุ่ง',
    'เป็ดขาว',
    'เป็ดดำ',
  ];

  // แพะ
  static const List<String> goatBreeds = [
    'แพะพื้นเมือง',
    'แพะบอร์',
    'แพะซาเนน',
    'แพะนูเบียน',
    'แพะอัลไพน์',
    'แพะลามันช่า',
  ];

  // แกะ
  static const List<String> sheepBreeds = [
    'แกะพื้นเมือง',
    'แกะดอร์เปอร์',
    'แกะกะตาดิน',
    'แกะเซนต์ครอยซ์',
    'แกะรอมาโนฟ',
  ];

  static List<String> getBreedsForAnimalType(AnimalType type) {
    switch (type) {
      case AnimalType.BEEF_CATTLE:
        return beefCattleBreeds;
      case AnimalType.DAIRY_CATTLE:
        return dairyCattleBreeds;
      case AnimalType.BUFFALO:
        return buffaloBreeds;
      case AnimalType.SWINE:
        return swineBreeds;
      case AnimalType.CHICKEN:
        return chickenBreeds;
      case AnimalType.DUCK:
        return duckBreeds;
      case AnimalType.GOAT:
        return goatBreeds;
      case AnimalType.SHEEP:
        return sheepBreeds;
      default:
        return ['ไม่ระบุ'];
    }
  }
}