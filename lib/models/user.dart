enum UserRole {
  ADMIN,
  OFFICER, 
  FARM_OWNER,
  FARM_EMPLOYEE
}

class User {
  final String id;
  final String username;
  final String email;
  final UserRole role;
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String? nationalId;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final bool isActive;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.nationalId,
    required this.createdAt,
    this.lastLoginAt,
    this.isActive = true,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      role: UserRole.values.firstWhere(
        (e) => e.toString().split('.').last == json['role'],
        orElse: () => UserRole.FARM_EMPLOYEE,
      ),
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      phoneNumber: json['phoneNumber'],
      nationalId: json['nationalId'],
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      lastLoginAt: json['lastLoginAt'] != null ? DateTime.parse(json['lastLoginAt']) : null,
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'role': role.toString().split('.').last,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'nationalId': nationalId,
      'createdAt': createdAt.toIso8601String(),
      'lastLoginAt': lastLoginAt?.toIso8601String(),
      'isActive': isActive,
    };
  }

  String get fullName => '$firstName $lastName';

  bool canManageUsers() => role == UserRole.ADMIN;
  bool canDeleteData() => role == UserRole.ADMIN;
  bool canEditAllData() => role == UserRole.ADMIN || role == UserRole.OFFICER;
  bool canManageFarm(String farmId) => role == UserRole.ADMIN || role == UserRole.OFFICER || 
    (role == UserRole.FARM_OWNER && id == farmId);
  bool canInputProductionData() => role != UserRole.ADMIN;
}