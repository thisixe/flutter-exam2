import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('en'));
  }

  late Map<String, String> _localizedStrings;

  Future<bool> load() async {
    _localizedStrings = _translations[locale.languageCode] ?? _translations['en']!;
    return true;
  }

  String translate(String key) => _localizedStrings[key] ?? key;

  static const Map<String, Map<String, String>> _translations = {
    'en': {
      // Home Screen
      'welcome_back': 'Welcome Back',
      'medication_scanner': 'Medication Scanner',
      'scan_medication': 'Scan Medication',
      'tap_to_scan': 'Tap to scan a medication label\nand check for allergies',
      'your_activity': 'Your Activity',
      'medications_scanned': 'Medications Scanned',
      'potential_allergies': 'Potential Allergies',
      'days_tracked': 'Days Tracked',
      'recent_scans': 'Recent Scans',
      'view_all': 'View All',
      'start_scanning': 'Start scanning to build your history',

      // Scanning Screen
      'position_medication': 'Position medication label\ninside the frame',
      'processing': 'Processing...',

      // Results Screen
      'scan_results': 'Scan Results',
      'allergy_alert': '⚠️ Allergy Alert',
      'allergy_detected': 'Potential allergy risk detected',
      'instructions': 'Instructions',
      'how_to_take': 'How to Take',
      'warnings': 'Warnings',
      'warnings_side_effects': 'Warnings & Side Effects',
      'dosage': 'Dosage',
      'frequency': 'Frequency',
      'status': 'Status',
      'check_allergies': '✓ Check Allergies',
      'safe': '✓ Safe',
      'discard': 'Discard',
      'save': 'Save',
      'save_medication': 'Save Medication',
      'edit_details': 'Edit Details',

      // History Screen
      'scanned_medications': 'Scanned Medications',
      'all': 'All',
      'with_allergies': 'With Allergies',
      'no_history': 'No scan history yet',
      'no_results_found': 'No medications found for this filter',

      // Profile Screen
      'user_profile': 'User Profile',
      'edit_profile': 'Edit Profile',
      'enter_your_name': 'Enter your name',
      'no_name_set': 'No name set',
      'my_allergies': 'My Allergies',
      'allergy_info_desc': 'List substances you are allergic to (e.g. Penicillin, Aspirin). AI will check these against scanned medications.',
      'add_allergy_hint': 'Add drug name or family',
      'no_allergies_listed': 'None listed. Add one above.',
      'language': 'Language',
      'notifications': 'Notifications',
      'privacy_security': 'Privacy & Security',
      'about_app': 'About App',
      'medication_reminders': 'Medication Reminders',
      'medication_reminders_desc': 'Get reminded to take your medications',
      'app_updates': 'App Updates',
      'app_updates_desc': 'Notifications about new features',
      'clear_data': 'Clear All Data',
      'clear_data_warning': 'This will permanently delete all your scanned medications and history.',
      'change_password': 'Change Password',
      'app_version': 'App Version',
      'developer': 'Developer',
      'credits': 'Credits',
      'privacy_policy': 'Privacy Policy',
      'terms_of_service': 'Terms of Service',

      // Common
      'scanned_on': 'Scanned on',
      'login': 'Login',
      'register': 'Register',
      'logout': 'Logout',
      'email': 'Email',
      'password': 'Password',
      'name': 'Name',
      'switch_to_register': 'Don\'t have an account? Register',
      'switch_to_login': 'Already have an account? Login',
      'app_title': 'MedScanner AI',
    },
    'th': {
      // Home Screen
      'welcome_back': 'ยินดีต้อนรับกลับมา',
      'medication_scanner': 'เครื่องสแกนยา',
      'scan_medication': 'สแกนยา',
      'tap_to_scan': 'แตะเพื่อสแกนฉลากยา\nและตรวจสอบการแพ้',
      'your_activity': 'กิจกรรมของคุณ',
      'medications_scanned': 'ยาที่สแกนแล้ว',
      'potential_allergies': 'ความเสี่ยงที่พบ',
      'days_tracked': 'วันที่ติดตาม',
      'recent_scans': 'สแกนล่าสุด',
      'view_all': 'ดูทั้งหมด',
      'start_scanning': 'เริ่มสแกนเพื่อสร้างประวัติของคุณ',

      // Scanning Screen
      'position_medication': 'วางฉลากยาไว้\nในกรอบ',
      'processing': 'กำลังประมวลผล...',

      // Results Screen
      'scan_results': 'ผลการสแกน',
      'allergy_alert': '⚠️ แจ้งเตือนการแพ้ยา',
      'allergy_detected': 'พบความเสี่ยงที่อาจเกิดอาการแพ้',
      'instructions': 'วิธีใช้ยา',
      'how_to_take': 'วิธีการกิน',
      'warnings': 'คำเตือน',
      'warnings_side_effects': 'คำเตือนและผลข้างเคียง',
      'dosage': 'ปริมาณ',
      'frequency': 'ความถี่',
      'status': 'สถานะ',
      'check_allergies': '✓ ตรวจสอบการแพ้',
      'safe': '✓ ปลอดภัย',
      'discard': 'ยกเลิก',
      'save': 'บันทึก',
      'save_medication': 'บันทึกข้อมูลยา',
      'edit_details': 'แก้ไขรายละเอียด',

      // History Screen
      'scanned_medications': 'รายการยาที่สแกน',
      'all': 'ทั้งหมด',
      'with_allergies': 'เสี่ยงแพ้ยา',
      'no_history': 'ยังไม่มีประวัติการสแกน',
      'no_results_found': 'ไม่พบรายการที่ตรงกับตัวกรอง',

      // Profile Screen
      'user_profile': 'ข้อมูลผู้ใช้',
      'edit_profile': 'แก้ไขโปรไฟล์',
      'enter_your_name': 'ระบุชื่อของคุณ',
      'no_name_set': 'ยังไม่ได้ระบุชื่อ',
      'my_allergies': 'ประวัติการแพ้ยาของฉัน',
      'allergy_info_desc': 'ระบุชื่อยาหรือกลุ่มยาที่คุณแพ้ (เช่น Penicillin, Aspirin) AI จะใช้ข้อมูลนี้ตรวจสอบกับยาที่คุณสแกน',
      'add_allergy_hint': 'เพิ่มชื่อยาหรือกลุ่มยา',
      'no_allergies_listed': 'ไม่มีข้อมูลการแพ้ (กดเพิ่มด้านบน)',
      'language': 'ภาษา',
      'notifications': 'การแจ้งเตือน',
      'privacy_security': 'ความเป็นส่วนตัวและความปลอดภัย',
      'about_app': 'เกี่ยวกับแอป',
      'medication_reminders': 'แจ้งเตือนการทานยา',
      'medication_reminders_desc': 'แจ้งเตือนเมื่อถึงเวลาทานยาของคุณ',
      'app_updates': 'อัปเดตแอป',
      'app_updates_desc': 'แจ้งเตือนฟีเจอร์ใหม่ๆ',
      'clear_data': 'ล้างข้อมูลทั้งหมด',
      'clear_data_warning': 'การดำเนินการนี้จะลบประวัติการสแกนยาทั้งหมดอย่างถาวร',
      'change_password': 'เปลี่ยนรหัสผ่าน',
      'app_version': 'เวอร์ชันแอป',
      'developer': 'ผู้พัฒนา',
      'credits': 'เครดิต',
      'privacy_policy': 'นโยบายความเป็นส่วนตัว',
      'terms_of_service': 'ข้อกำหนดการใช้งาน',

      // Common
      'scanned_on': 'สแกนเมื่อ',
      'login': 'เข้าสู่ระบบ',
      'register': 'ลงทะเบียน',
      'logout': 'ออกจากระบบ',
      'email': 'อีเมล',
      'password': 'รหัสผ่าน',
      'name': 'ชื่อ',
      'switch_to_register': 'ยังไม่มีบัญชี? ลงทะเบียนที่นี่',
      'switch_to_login': 'มีบัญชีอยู่แล้ว? เข้าสู่ระบบ',
      'app_title': 'MedScanner AI',
    }
  };
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'th'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
