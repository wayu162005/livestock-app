class MilkProduction {
  final String id;
  final String livestockId;
  final String farmId;
  final DateTime recordDate;
  final double morningMilk;
  final double eveningMilk;
  final double totalMilk;
  final String milkQuality;
  final String? notes;
  final String recordedBy;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const MilkProduction({
    required this.id,
    required this.livestockId,
    required this.farmId,
    required this.recordDate,
    required this.morningMilk,
    required this.eveningMilk,
    required this.totalMilk,
    required this.milkQuality,
    this.notes,
    required this.recordedBy,
    required this.createdAt,
    this.updatedAt,
  });

  // Factory constructor สำหรับสร้างจาก JSON/Map
  factory MilkProduction.fromJson(Map<String, dynamic> json) {
    return MilkProduction(
      id: json['id'] as String,
      livestockId: json['livestock_id'] as String,
      farmId: json['farm_id'] as String,
      recordDate: json['record_date'] is String 
          ? DateTime.parse(json['record_date'])
          : json['record_date'] as DateTime,
      morningMilk: (json['morning_milk'] as num?)?.toDouble() ?? 0.0,
      eveningMilk: (json['evening_milk'] as num?)?.toDouble() ?? 0.0,
      totalMilk: (json['total_milk'] as num?)?.toDouble() ?? 0.0,
      milkQuality: json['milk_quality'] as String? ?? 'Good',
      notes: json['notes'] as String?,
      recordedBy: json['recorded_by'] as String,
      createdAt: json['created_at'] is String 
          ? DateTime.parse(json['created_at'])
          : json['created_at'] as DateTime,
      updatedAt: json['updated_at'] != null
          ? (json['updated_at'] is String 
              ? DateTime.parse(json['updated_at'])
              : json['updated_at'] as DateTime)
          : null,
    );
  }

  // Method สำหรับแปลงเป็น JSON/Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'livestock_id': livestockId,
      'farm_id': farmId,
      'record_date': recordDate.toIso8601String(),
      'morning_milk': morningMilk,
      'evening_milk': eveningMilk,
      'total_milk': totalMilk,
      'milk_quality': milkQuality,
      'notes': notes,
      'recorded_by': recordedBy,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Method สำหรับแปลงเป็น Map สำหรับ Google Sheets
  Map<String, dynamic> toGoogleSheetsMap() {
    return {
      'ID': id,
      'Livestock ID': livestockId,
      'Farm ID': farmId,
      'Record Date': '${recordDate.day.toString().padLeft(2, '0')}/${recordDate.month.toString().padLeft(2, '0')}/${recordDate.year}',
      'Morning Milk (L)': morningMilk.toString(),
      'Evening Milk (L)': eveningMilk.toString(),
      'Total Milk (L)': totalMilk.toString(),
      'Milk Quality': milkQuality,
      'Notes': notes ?? '',
      'Recorded By': recordedBy,
      'Created At': createdAt.toIso8601String(),
      'Updated At': updatedAt?.toIso8601String() ?? '',
    };
  }

  // Copy with method สำหรับสร้าง instance ใหม่พร้อมค่าที่เปลี่ยนแปลง
  MilkProduction copyWith({
    String? id,
    String? livestockId,
    String? farmId,
    DateTime? recordDate,
    double? morningMilk,
    double? eveningMilk,
    double? totalMilk,
    String? milkQuality,
    String? notes,
    String? recordedBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MilkProduction(
      id: id ?? this.id,
      livestockId: livestockId ?? this.livestockId,
      farmId: farmId ?? this.farmId,
      recordDate: recordDate ?? this.recordDate,
      morningMilk: morningMilk ?? this.morningMilk,
      eveningMilk: eveningMilk ?? this.eveningMilk,
      totalMilk: totalMilk ?? this.totalMilk,
      milkQuality: milkQuality ?? this.milkQuality,
      notes: notes ?? this.notes,
      recordedBy: recordedBy ?? this.recordedBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Validation methods
  bool get isValid {
    return id.isNotEmpty &&
           livestockId.isNotEmpty &&
           farmId.isNotEmpty &&
           recordedBy.isNotEmpty &&
           totalMilk >= 0 &&
           (morningMilk + eveningMilk == totalMilk);
  }

  bool get hasValidMilkAmount {
    return morningMilk > 0 || eveningMilk > 0;
  }

  // Getter สำหรับคำนวณค่าต่าง ๆ
  String get formattedRecordDate {
    return '${recordDate.day.toString().padLeft(2, '0')}/${recordDate.month.toString().padLeft(2, '0')}/${recordDate.year + 543}';
  }

  String get milkQualityDisplayText {
    switch (milkQuality) {
      case 'Excellent':
        return 'ดีเยี่ยม';
      case 'Good':
        return 'ดี';
      case 'Fair':
        return 'ปานกลาง';
      case 'Poor':
        return 'ต่ำ';
      default:
        return milkQuality;
    }
  }

  double get averageDailyMilk {
    return totalMilk;
  }

  // เปอร์เซ็นต์การผลิตน้ำนมเช้า/เย็น
  double get morningMilkPercentage {
    return totalMilk > 0 ? (morningMilk / totalMilk) * 100 : 0;
  }

  double get eveningMilkPercentage {
    return totalMilk > 0 ? (eveningMilk / totalMilk) * 100 : 0;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MilkProduction &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          livestockId == other.livestockId &&
          farmId == other.farmId &&
          recordDate == other.recordDate &&
          morningMilk == other.morningMilk &&
          eveningMilk == other.eveningMilk &&
          totalMilk == other.totalMilk &&
          milkQuality == other.milkQuality &&
          notes == other.notes &&
          recordedBy == other.recordedBy;

  @override
  int get hashCode =>
      id.hashCode ^
      livestockId.hashCode ^
      farmId.hashCode ^
      recordDate.hashCode ^
      morningMilk.hashCode ^
      eveningMilk.hashCode ^
      totalMilk.hashCode ^
      milkQuality.hashCode ^
      notes.hashCode ^
      recordedBy.hashCode;

  @override
  String toString() {
    return 'MilkProduction{id: $id, livestockId: $livestockId, farmId: $farmId, recordDate: $recordDate, morningMilk: $morningMilk, eveningMilk: $eveningMilk, totalMilk: $totalMilk, milkQuality: $milkQuality, notes: $notes, recordedBy: $recordedBy, createdAt: $createdAt}';
  }

  // Static methods สำหรับสร้าง instance พิเศษ
  static MilkProduction empty() {
    return MilkProduction(
      id: '',
      livestockId: '',
      farmId: '',
      recordDate: DateTime.now(),
      morningMilk: 0.0,
      eveningMilk: 0.0,
      totalMilk: 0.0,
      milkQuality: 'Good',
      recordedBy: '',
      createdAt: DateTime.now(),
    );
  }

  // สำหรับสร้าง sample data ในการทestcase
  static MilkProduction sample({
    String? id,
    String? livestockId,
    String? farmId,
    DateTime? recordDate,
    double? morningMilk,
    double? eveningMilk,
    String? milkQuality,
    String? recordedBy,
  }) {
    final morning = morningMilk ?? 5.5;
    final evening = eveningMilk ?? 4.2;
    return MilkProduction(
      id: id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      livestockId: livestockId ?? 'livestock_001',
      farmId: farmId ?? 'farm_001',
      recordDate: recordDate ?? DateTime.now(),
      morningMilk: morning,
      eveningMilk: evening,
      totalMilk: morning + evening,
      milkQuality: milkQuality ?? 'Good',
      notes: 'Sample milk production record',
      recordedBy: recordedBy ?? 'user_001',
      createdAt: DateTime.now(),
    );
  }
}