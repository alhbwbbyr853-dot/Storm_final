import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;

  Future<void> signup() async {
    if (nameController.text.isEmpty || emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar("تنبيه", "يرجى ملء جميع الحقول", backgroundColor: Colors.orange);
      return;
    }

    try {
      isLoading.value = true;

      // إنشاء حساب جديد في Firebase
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      Get.snackbar("نجاح", "تم إنشاء الحساب بنجاح");
      Get.offAllNamed('/home'); // الانتقال للرئيسية

    } on FirebaseAuthException catch (e) {
      String message = "حدث خطأ";
      if (e.code == 'weak-password') {
        message = "كلمة المرور ضعيفة جداً";
      } else if (e.code == 'email-already-in-use') {
        message = "هذا البريد مسجل مسبقاً";
      }
      Get.snackbar("خطأ", message, backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}