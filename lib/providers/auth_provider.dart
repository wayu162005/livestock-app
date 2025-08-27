import 'package:flutter/foundation.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  bool _isAuthenticated = false;

  // Getters
  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Login method
  Future<bool> login(String username, String password) async {
    try {
      _setLoading(true);
      
      // จำลองการเรียก API
      await Future.delayed(Duration(seconds: 1));
      
      // ตัวอย่างการ login (ควรเปลี่ยนเป็นการเรียก API จริง)
      if (username == "farmer" && password == "password") {
        _currentUser = User(
          id: "1",
          username: username,
          email: "farmer@example.com",
          role: UserRole.FARM_OWNER,  // สำหรับเกษตรกร
          firstName: "สมชาย",
          lastName: "เกษตรกร",
          phoneNumber: "0812345678",
          nationalId: "1234567890123",
          createdAt: DateTime.now(),
          lastLoginAt: DateTime.now(),
          isActive: true,
        );
        
        _isAuthenticated = true;
        print('AuthProvider - Login successful');
        print('AuthProvider - User: ${_currentUser!.fullName}');
        print('AuthProvider - Role: ${_currentUser!.role}');
        
      } else if (username == "admin" && password == "password") {
        _currentUser = User(
          id: "2",
          username: username,
          email: "admin@example.com",
          role: UserRole.ADMIN,
          firstName: "ผู้ดูแล",
          lastName: "ระบบ",
          phoneNumber: "0812345679",
          createdAt: DateTime.now(),
          lastLoginAt: DateTime.now(),
          isActive: true,
        );
        
        _isAuthenticated = true;
        print('AuthProvider - Admin login successful');
        
      } else if (username == "officer" && password == "password") {
        _currentUser = User(
          id: "3",
          username: username,
          email: "officer@example.com",
          role: UserRole.OFFICER,
          firstName: "เจ้าหน้าที่",
          lastName: "ประจำ",
          phoneNumber: "0812345680",
          createdAt: DateTime.now(),
          lastLoginAt: DateTime.now(),
          isActive: true,
        );
        
        _isAuthenticated = true;
        print('AuthProvider - Officer login successful');
        
      } else if (username == "employee" && password == "password") {
        _currentUser = User(
          id: "4",
          username: username,
          email: "employee@example.com",
          role: UserRole.FARM_EMPLOYEE,
          firstName: "พนักงาน",
          lastName: "ฟาร์ม",
          phoneNumber: "0812345681",
          createdAt: DateTime.now(),
          lastLoginAt: DateTime.now(),
          isActive: true,
        );
        
        _isAuthenticated = true;
        print('AuthProvider - Employee login successful');
        
      } else {
        _currentUser = null;
        _isAuthenticated = false;
        print('AuthProvider - Login failed: Invalid credentials');
      }
      
      _setLoading(false);
      return _isAuthenticated;
      
    } catch (e) {
      print('AuthProvider - Login error: $e');
      _currentUser = null;
      _isAuthenticated = false;
      _setLoading(false);
      return false;
    }
  }

  // Logout method
  Future<void> logout() async {
    _currentUser = null;
    _isAuthenticated = false;
    notifyListeners();
    print('AuthProvider - User logged out');
  }

  // Check if user is logged in (เช่น จาก SharedPreferences)
  Future<void> checkAuthStatus() async {
    _setLoading(true);
    
    try {
      // TODO: ตรวจสอบจาก SharedPreferences หรือ secure storage
      // ตัวอย่าง:
      // final token = await storage.read(key: 'auth_token');
      // if (token != null) {
      //   // ตรวจสอบ token และโหลดข้อมูล user
      // }
      
      await Future.delayed(Duration(milliseconds: 500)); // จำลองการตรวจสอบ
      
      // ตัวอย่าง: ไม่มี user ที่ login อยู่
      _currentUser = null;
      _isAuthenticated = false;
      
    } catch (e) {
      print('AuthProvider - Check auth error: $e');
      _currentUser = null;
      _isAuthenticated = false;
    } finally {
      _setLoading(false);
    }
  }
}