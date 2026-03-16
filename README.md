# flutter_application_1

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.




 แอปพลิเคชันสำหรับสรุปข้อความด้วยเทคโนโลยี Generative AI (Google Gemini 1.5 Flash) พัฒนาขึ้นสำหรับการสอบปฏิบัติการครั้งที่ 2 (Lab Exam 2) รายวิชา Enterprise Flutter Application Development

**พัฒนาระบบโดย (นักศึกษาคณะวิศวกรรมคอมพิวเตอร์):**
- Tawatchai Raksawong (รหัสนักศึกษา:6611130018)

---

## 🏗️ โครงสร้างสถาปัตยกรรม (Architecture & Core)
โปรเจกต์นี้ถูกออกแบบโดยยึดหลัก **Clean Architecture** แบ่งแยกเลเยอร์การทำงานอย่างชัดเจนเพื่อให้ระบบมี Scalability และ Maintainability สูงสุด:

- **`core/`**: จัดการส่วนตั้งค่าหลักของระบบ เช่น `app_router.dart` (การนำทาง) และ `service_locator.dart` (Dependency Injection)
- **`data/`**: จัดการการเชื่อมต่อข้อมูลภายนอก (API) 
- **`domain/`**: จัดการ Business Logic และ Models
- **`presentation/`**: จัดการหน้าจอ UI (Screens) และ State Management

---

## 🛠️ เทคโนโลยีและแพ็กเกจที่ใช้ (Tech Stack)
แอปพลิเคชันนี้ผ่านเกณฑ์ข้อบังคับทางเทคนิคระดับ Enterprise ดังนี้:

- **State Management:** `flutter_riverpod` สำหรับจัดการสถานะของ UI และ API แบบ Reactive
- **Routing & Navigation:** `auto_route` สำหรับจัดการเส้นทางและการเปลี่ยนหน้าจอ
- **Dependency Injection:** `get_it` สำหรับฉีด Dependencies เข้าสู่ระบบ
- **Networking:** `dio` สำหรับยิง REST API ไปยัง Google Gemini API
- **Environment Security:** `flutter_dotenv` สำหรับซ่อน API Key ไม่ให้หลุดไปกับ Source Code
