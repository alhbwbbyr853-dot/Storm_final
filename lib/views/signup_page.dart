

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/signup_controller.dart';

class SignupPage extends StatelessWidget {
  final SignupController controller = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("إنشاء حساب جديد", style: TextStyle(color: Colors.redAccent, fontSize: 28, fontWeight: FontWeight.bold)),
              SizedBox(height: 40),

              // حقل الاسم
              TextField(
                controller: controller.nameController,
                style: TextStyle(color: Colors.white),
                decoration: _buildInputDecoration("الاسم الكامل"),
              ),
              SizedBox(height: 20),

              // حقل البريد
              TextField(
                controller: controller.emailController,
                style: TextStyle(color: Colors.white),
                decoration: _buildInputDecoration("البريد الإلكتروني"),
              ),
              SizedBox(height: 20),

              // حقل كلمة المرور
              TextField(
                controller: controller.passwordController,
                obscureText: true,
                style: TextStyle(color: Colors.white),
                decoration: _buildInputDecoration("كلمة المرور"),
              ),
              SizedBox(height: 30),

              // زر التسجيل
              Obx(() => controller.isLoading.value
                  ? CircularProgressIndicator(color: Colors.redAccent)
                  : ElevatedButton(
                onPressed: () => controller.signup(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("تسجيل الحساب", style: TextStyle(color: Colors.white)),
              )),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.grey),
      enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.redAccent)),
      focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
    );
  }
}