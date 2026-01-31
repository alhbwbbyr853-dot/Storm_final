import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'views/Slashscreen.dart';
// استيراد الخدمات والواجهات (تأكد من صحة المسارات في مشروعك)
import 'Services/auth_service.dart';
import 'Services/translation.dart';
import 'views/home_page.dart';
import 'views/login_pages.dart';
import 'views/signup_page.dart';
import 'views/cart_page.dart';

void main() async {
  // التأكد من تهيئة أدوات فلاتر قبل تشغيل التطبيق
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة Firebase
  await Firebase.initializeApp();

  // حقن الخدمات (Dependency Injection) لتعمل على مستوى التطبيق بالكامل
  Get.put(AuthService());

  runApp(const StormStoreApp());
}

class StormStoreApp extends StatelessWidget {
  const StormStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // إعدادات العنونة واللغة
      debugShowCheckedModeBanner: false,
      title: 'Storm Store',

      // الترجمة (Localization)
      translations: MyTranslation(),
      locale: const Locale('ar'), // اللغة الافتراضية
      fallbackLocale: const Locale('en'), // لغة الاحتياط

      // الثيم (Theme) - اللون الأسود والأحمر كما طلبت
      theme: ThemeData(brightness: Brightness.light,

      scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.red,
          titleTextStyle: TextStyle(color: Colors.white),
        )
      ),
          darkTheme: ThemeData(brightness: Brightness.dark,
              scaffoldBackgroundColor: Colors.black,
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.red,
                titleTextStyle: TextStyle(color: Colors.black),
              )


      ),


      // إدارة الجلسة (Session Management)
      // إذا كان المستخدم مسجلاً دخوله مسبقاً يذهب للرئيسية، وإلا يذهب لصفحة الدخول
      initialRoute: FirebaseAuth.instance.currentUser == null ? '/login' : '/home',

      // خريطة التنقل (Routes)
      getPages: [
        GetPage(name: '/Slash', page: () => Splashscreen()),
        GetPage(name: '/login', page: () => LoginPage()),
        GetPage(name: '/signup', page: () => SignupPage()),
        GetPage(name: '/home', page: () => HomePage()),
        GetPage(name: '/cart', page: () => CartPage()),
      ],
    );
  }
}

