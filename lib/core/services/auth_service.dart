// แก้ไข import path ให้ถูกต้องตามโครงสร้างโฟลเดอร์
import '../services/google_sheets_service.dart'; // หรือ path ที่ถูกต้อง
import '../../models/user.dart';
import '../constants/app_constants.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class AuthService {
  final GoogleSheetsService _sheetsService = GoogleSheetsService();

  Future<User?> login(String username, String password) async {
    try {
      // Get all users from Google Sheets
      final users = await _sheetsService.getUsers();
      
      // Hash the provided password
      final hashedPassword = _hashPassword(password);
      
      // Find user with matching username and password
      final user = users.firstWhere(
        (user) => user['username'] == username && user['password'] == hashedPassword,
        orElse: () => <String, dynamic>{},
      );
      
      if (user.isNotEmpty) {
        // Update last login time
        user['lastLoginAt'] = DateTime.now().toIso8601String();
        await _sheetsService.updateUser(user);
        
        return User.fromJson(user);
      }
      
      return null;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<User?> register(Map<String, dynamic> userData) async {
    try {
      // Check if username already exists
      final existingUsers = await _sheetsService.getUsers();
      final usernameExists = existingUsers.any(
        (user) => user['username'] == userData['username'],
      );
      
      if (usernameExists) {
        throw Exception('Username already exists');
      }
      
      // Hash password
      userData['password'] = _hashPassword(userData['password']);
      userData['id'] = _generateUserId();
      userData['createdAt'] = DateTime.now().toIso8601String();
      userData['isActive'] = true;
      
      // Add user to Google Sheets
      await _sheetsService.addUser(userData);
      
      return User.fromJson(userData);
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  String _generateUserId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}