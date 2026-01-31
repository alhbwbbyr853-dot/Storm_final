import 'package:get/get.dart';

class MyTranslation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'ar': {
      'login': 'تسجيل الدخول',
      'signup': 'إنشاء حساب',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'home': 'الرئيسية',
      'categories': 'الفئات',
      'cart': 'السلة',
      'total': 'الإجمالي',
      'checkout': 'إتمام الشراء',
      'lang': 'اللغة',
    },
    'en': {
      'login': 'Login',
      'signup': 'Sign Up',
      'email': 'Email Address',
      'password': 'Password',
      'home': 'Home',
      'categories': 'Categories',
      'cart': 'Cart',
      'total': 'Total',
      'checkout': 'Checkout',
      'lang': 'Language',
    }
  };
}
