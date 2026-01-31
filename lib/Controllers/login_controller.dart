import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginController extends GetxController {
  // تعريف المتحكمات للنصوص
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // متغير لمراقبة حالة التحميل
  var isLoading = false.obs;

  // متغير لإظهار وإخفاء كلمة المرور
  var isPasswordVisible = false.obs;

  // دالة تغيير رؤية كلمة المرور
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  // دالة تسجيل الدخول عبر Firebase
  Future<void> login() async {
    // التأكد من أن الحقول ليست فارغة
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar("تنبيه", "يرجى ملء جميع الحقول",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }

    try {
      isLoading.value = true; // بدء التحميل

      // تنفيذ عملية تسجيل الدخول مع حذف المسافات الزائدة من الإيميل .trim()
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      // في حال النجاح، التوجه للصفحة الرئيسية
      Get.offAllNamed('/home');

    } on FirebaseAuthException catch (e) {
      // معالجة أخطاء فايربيس الشائعة
      String message = "حدث خطأ ما";
      if (e.code == 'user-not-found') {
        message = "هذا البريد غير مسجل، يرجى إنشاء حساب جديد";
      } else if (e.code == 'wrong-password') {
        message = "كلمة المرور غير صحيحة";
      } else if (e.code == 'invalid-email') {
        message = "تنسيق البريد الإلكتروني غير صحيح";
      }

      Get.snackbar("فشل الدخول", message,
          backgroundColor: Colors.red, colorText: Colors.white);
    } catch (e) {
      Get.snackbar("خطأ", e.toString());
    } finally {
      isLoading.value = false; // إيقاف التحميل
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}