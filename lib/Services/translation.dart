import 'package:get/get.dart';

class MyTranslation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'ar': {
      'store_name': 'ستورم ستور',
      'login': 'تسجيل الدخول',
      'signup': 'إنشاء حساب',
      'logout': 'تسجيل الخروج',
      'email': 'البريد الإلكتروني',
      'pass': 'كلمة المرور',
      'cart': 'سلة المشتريات',
      'add_to_cart': 'إضافة للسلة',
      'total': 'الإجمالي الكلي',
      'empty_cart': 'السلة فارغة حالياً',
      'payment': 'إتمام عملية الدفع',
      'welcome': 'مرحباً بك في ستورم',
      'home':'الرئيسية',
      'dark_mode':'الوضع الداكن',
      'add':'إضافة منتج',
      'mangement':'إدارة وحذف المنتجات',
    },
    'en': {
      'store_name': 'STORM STORE',
      'login': 'Login',
      'signup': 'Sign Up',
      'logout': 'Logout',
      'email': 'Email Address',
      'pass': 'Password',
      'cart': 'Shopping Cart',
      'add_to_cart': 'Add to Cart',
      'total': 'Grand Total',
      'empty_cart': 'Your cart is empty',
      'payment': 'Checkout',
      'welcome': 'Welcome to Storm',
      'home':'Home',
      'dark_mode':'Dark',
      'add':'AddProduct',
      'mangement':'Mangment',
    },
  };
}

