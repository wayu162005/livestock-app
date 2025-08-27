class AppStrings {
  // Authentication
  static const String loginTitle = 'เข้าสู่ระบบ';
  static const String registerTitle = 'ลงทะเบียน';
  static const String username = 'ชื่อผู้ใช้';
  static const String password = 'รหัสผ่าน';
  static const String confirmPassword = 'ยืนยันรหัสผ่าน';
  static const String login = 'เข้าสู่ระบบ';
  static const String register = 'ลงทะเบียน';
  static const String forgotPassword = 'ลืมรหัสผ่าน?';
  static const String dontHaveAccount = 'ยังไม่มีบัญชี?';
  static const String alreadyHaveAccount = 'มีบัญชีแล้ว?';
  
  // Dashboard
  static const String dashboard = 'หน้าหลัก';
  static const String totalFarms = 'ฟาร์มทั้งหมด';
  static const String totalLivestock = 'ปศุสัตว์ทั้งหมด';
  static const String totalUsers = 'ผู้ใช้ทั้งหมด';
  static const String recentActivity = 'กิจกรรมล่าสุด';
  
  // Farm Management
  static const String farmManagement = 'จัดการฟาร์ม';
  static const String addFarm = 'เพิ่มฟาร์ม';
  static const String editFarm = 'แก้ไขฟาร์ม';
  static const String farmName = 'ชื่อฟาร์ม';
  static const String farmLocation = 'ที่ตั้งฟาร์ม';
  static const String farmSize = 'ขนาดฟาร์ม';
  
  // Livestock Management
  static const String livestockManagement = 'จัดการปศุสัตว์';
  static const String addLivestock = 'เพิ่มปศุสัตว์';
  static const String editLivestock = 'แก้ไขปศุสัตว์';
  static const String livestockId = 'รหัสปศุสัตว์';
  static const String animalType = 'ประเภทสัตว์';
  static const String breed = 'สายพันธุ์';
  static const String gender = 'เพศ';
  static const String birthDate = 'วันเกิด';
  
  // Animal Types
  static const String cattle = 'โค';
  static const String buffalo = 'กระบือ';
  static const String pig = 'สุกร';
  static const String chicken = 'ไก่';
  static const String duck = 'เป็ด';
  static const String goat = 'แพะ';
  static const String sheep = 'แกะ';
  
  // Survey
  static const String survey = 'สำรวจข้อมูล';
  static const String newSurvey = 'สำรวจใหม่';
  static const String surveyResults = 'ผลการสำรวจ';
  
  // Marketplace
  static const String marketplace = 'ตลาดซื้อขาย';
  static const String sellLivestock = 'ขายปศุสัตว์';
  static const String buyLivestock = 'ซื้อปศุสัตว์';
  static const String price = 'ราคา';
  static const String weight = 'น้ำหนัก';
  
  // Finance
  static const String finance = 'การเงิน';
  static const String income = 'รายรับ';
  static const String expense = 'รายจ่าย';
  static const String profit = 'กำไร';
  static const String loss = 'ขาดทุน';
  
  // Production
  static const String production = 'ผลผลิต';
  static const String milkProduction = 'ผลผลิตน้ำนม';
  static const String eggProduction = 'ผลผลิตไข่';
  static const String dailyProduction = 'ผลผลิตรายวัน';
  
  // Common
  static const String save = 'บันทึก';
  static const String cancel = 'ยกเลิก';
  static const String delete = 'ลบ';
  static const String edit = 'แก้ไข';
  static const String add = 'เพิ่ม';
  static const String search = 'ค้นหา';
  static const String filter = 'กรอง';
  static const String refresh = 'รีเฟรช';
  static const String loading = 'กำลังโหลด...';
  static const String error = 'เกิดข้อผิดพลาด';
  static const String success = 'สำเร็จ';
  static const String confirm = 'ยืนยัน';
  static const String yes = 'ใช่';
  static const String no = 'ไม่';
  
  // Validation Messages
  static const String fieldRequired = 'กรุณากรอกข้อมูลในช่องนี้';
  static const String invalidEmail = 'รูปแบบอีเมลไม่ถูกต้อง';
  static const String invalidPhone = 'รูปแบบเบอร์โทรไม่ถูกต้อง';
  static const String passwordTooShort = 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
  static const String passwordsDoNotMatch = 'รหัสผ่านไม่ตรงกัน';
  static const String invalidNationalId = 'รูปแบบเลขบัตรประชาชนไม่ถูกต้อง';
}
