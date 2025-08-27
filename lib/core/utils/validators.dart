class Validators {
  // Required field validator
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกข้อมูล';
    }
    return null;
  }

  // Email validator
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกอีเมล';
    }
    
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'รูปแบบอีเมลไม่ถูกต้อง';
    }
    return null;
  }

  // Phone number validator
  static String? phoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกเบอร์โทรศัพท์';
    }
    
    final phoneRegex = RegExp(r'^[0-9]{10}$');
    if (!phoneRegex.hasMatch(value.trim().replaceAll('-', '').replaceAll(' ', ''))) {
      return 'เบอร์โทรศัพท์ไม่ถูกต้อง (ต้องเป็นตัวเลข 10 หลัก)';
    }
    return null;
  }

  // National ID validator (13 digits)
  static String? nationalId(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกเลขบัตรประจำตัวประชาชน';
    }
    
    final cleanValue = value.trim().replaceAll('-', '').replaceAll(' ', '');
    if (cleanValue.length != 13) {
      return 'เลขบัตรประจำตัวประชาชนต้องมี 13 หลัก';
    }
    
    if (!RegExp(r'^[0-9]+$').hasMatch(cleanValue)) {
      return 'เลขบัตรประจำตัวประชาชนต้องเป็นตัวเลขเท่านั้น';
    }
    return null;
  }

  // Positive number validator
  static String? positiveNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกตัวเลข';
    }
    
    final number = double.tryParse(value.trim());
    if (number == null) {
      return 'กรุณากรอกตัวเลขที่ถูกต้อง';
    }
    
    if (number <= 0) {
      return 'กรุณากรอกตัวเลขที่มากกว่า 0';
    }
    return null;
  }

  // Non-negative number validator (allows 0)
  static String? nonNegativeNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกตัวเลข';
    }
    
    final number = double.tryParse(value.trim());
    if (number == null) {
      return 'กรุณากรอกตัวเลขที่ถูกต้อง';
    }
    
    if (number < 0) {
      return 'กรุณากรอกตัวเลขที่มากกว่าหรือเท่ากับ 0';
    }
    return null;
  }

  // Integer validator
  static String? integer(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกตัวเลข';
    }
    
    final number = int.tryParse(value.trim());
    if (number == null) {
      return 'กรุณากรอกตัวเลขจำนวนเต็ม';
    }
    return null;
  }

  // Positive integer validator
  static String? positiveInteger(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกตัวเลข';
    }
    
    final number = int.tryParse(value.trim());
    if (number == null) {
      return 'กรุณากรอกตัวเลขจำนวนเต็ม';
    }
    
    if (number <= 0) {
      return 'กรุณากรอกตัวเลขที่มากกว่า 0';
    }
    return null;
  }

  // Password validator
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกรหัสผ่าน';
    }
    
    if (value.length < 6) {
      return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
    }
    return null;
  }

  // Confirm password validator
  static String? confirmPassword(String? value, String? originalPassword) {
    if (value == null || value.isEmpty) {
      return 'กรุณายืนยันรหัสผ่าน';
    }
    
    if (value != originalPassword) {
      return 'รหัสผ่านไม่ตรงกัน';
    }
    return null;
  }

  // Username validator
  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกชื่อผู้ใช้';
    }
    
    if (value.trim().length < 3) {
      return 'ชื่อผู้ใช้ต้องมีอย่างน้อย 3 ตัวอักษร';
    }
    
    if (value.trim().length > 20) {
      return 'ชื่อผู้ใช้ต้องไม่เกิน 20 ตัวอักษร';
    }
    
    final usernameRegex = RegExp(r'^[a-zA-Z0-9_]+$');
    if (!usernameRegex.hasMatch(value.trim())) {
      return 'ชื่อผู้ใช้ต้องประกอบด้วยตัวอักษร ตัวเลข และ _ เท่านั้น';
    }
    return null;
  }

  // Farm size validator
  static String? farmSize(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกขนาดฟาร์ม';
    }
    
    final size = double.tryParse(value.trim());
    if (size == null) {
      return 'กรุณากรอกตัวเลขที่ถูกต้อง';
    }
    
    if (size <= 0) {
      return 'ขนาดฟาร์มต้องมากกว่า 0';
    }
    
    if (size > 10000) {
      return 'ขนาดฟาร์มไม่ควรเกิน 10,000 ไร่';
    }
    return null;
  }

  // Animal count validator
  static String? animalCount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Allow empty for optional fields
    }
    
    final count = int.tryParse(value.trim());
    if (count == null) {
      return 'กรุณากรอกตัวเลขจำนวนเต็ม';
    }
    
    if (count < 0) {
      return 'จำนวนสัตว์ต้องไม่น้อยกว่า 0';
    }
    
    if (count > 100000) {
      return 'จำนวนสัตว์ไม่ควรเกิน 100,000 ตัว';
    }
    return null;
  }

  // Weight validator
  static String? weight(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกน้ำหนัก';
    }
    
    final weight = double.tryParse(value.trim());
    if (weight == null) {
      return 'กรุณากรอกตัวเลขที่ถูกต้อง';
    }
    
    if (weight <= 0) {
      return 'น้ำหนักต้องมากกว่า 0';
    }
    
    if (weight > 10000) {
      return 'น้ำหนักไม่ควรเกิน 10,000 กิโลกรัม';
    }
    return null;
  }

  // Price validator
  static String? price(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกราคา';
    }
    
    final price = double.tryParse(value.trim());
    if (price == null) {
      return 'กรุณากรอกตัวเลขที่ถูกต้อง';
    }
    
    if (price < 0) {
      return 'ราคาต้องไม่น้อยกว่า 0';
    }
    
    if (price > 10000000) {
      return 'ราคาไม่ควรเกิน 10 ล้านบาท';
    }
    return null;
  }

  // Milk production validator (liters per day)
  static String? milkProduction(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Allow empty
    }
    
    final liters = double.tryParse(value.trim());
    if (liters == null) {
      return 'กรุณากรอกตัวเลขที่ถูกต้อง';
    }
    
    if (liters < 0) {
      return 'ปริมาณน้ำนมต้องไม่น้อยกว่า 0';
    }
    
    if (liters > 100) {
      return 'ปริมาณน้ำนมต่อวันไม่ควรเกิน 100 ลิตร';
    }
    return null;
  }

  // Egg production validator (eggs per day)
  static String? eggProduction(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Allow empty
    }
    
    final eggs = int.tryParse(value.trim());
    if (eggs == null) {
      return 'กรุณากรอกตัวเลขจำนวนเต็ม';
    }
    
    if (eggs < 0) {
      return 'จำนวนไข่ต้องไม่น้อยกว่า 0';
    }
    
    if (eggs > 10000) {
      return 'จำนวนไข่ต่อวันไม่ควรเกิน 10,000 ฟอง';
    }
    return null;
  }

  // Generic min-max validator
  static String? Function(String?) minMax({
    required double min,
    required double max,
    required String fieldName,
    bool allowEmpty = false,
  }) {
    return (String? value) {
      if (allowEmpty && (value == null || value.trim().isEmpty)) {
        return null;
      }
      
      if (value == null || value.trim().isEmpty) {
        return 'กรุณากรอก$fieldName';
      }
      
      final number = double.tryParse(value.trim());
      if (number == null) {
        return 'กรุณากรอกตัวเลขที่ถูกต้อง';
      }
      
      if (number < min || number > max) {
        return '$fieldName ต้องอยู่ระหว่าง $min - $max';
      }
      
      return null;
    };
  }

  // Combine multiple validators
  static String? Function(String?) combine(List<String? Function(String?)> validators) {
    return (String? value) {
      for (final validator in validators) {
        final result = validator(value);
        if (result != null) {
          return result;
        }
      }
      return null;
    };
  }
}