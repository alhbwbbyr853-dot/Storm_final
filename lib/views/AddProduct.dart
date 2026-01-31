import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class AddProductScreen extends StatelessWidget {
  // حقول الإدخال
  final TextEditingController titleArController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController imageController = TextEditingController();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("إضافة منتج للمتجر"),
        backgroundColor: Colors.red[700],
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              _buildInputFields(titleArController, "اسم المنتج باللغة العربية", Icons.shopping_bag),
              const SizedBox(height: 15),
              _buildInputFields(priceController, "السعر (بالدولار أو الريال)", Icons.attach_money, isNumber: true),
              const SizedBox(height: 15),
              _buildInputFields(imageController, "رابط صورة المنتج (URL)", Icons.link),
              const SizedBox(height: 40),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[700],
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _saveProductToFirebase(),
                child: const Text("حفظ المنتج الآن", style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // دالة الحفظ
  Future<void> _saveProductToFirebase() async {
    if (titleArController.text.isEmpty || priceController.text.isEmpty || imageController.text.isEmpty) {
      Get.snackbar("تنبيه", "جميع الحقول مطلوبة لإضافة المنتج", backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }

    try {
      // إنشاء ID تلقائي للمنتج
      String docId = DateTime.now().millisecondsSinceEpoch.toString();

      await _db.collection('products').doc(docId).set({
        'id': docId,
        'titleAr': titleArController.text,
        'price': double.parse(priceController.text),
        'image': imageController.text,
        'quantity': 1, // كمية افتراضية عند الإضافة
      });

      Get.snackbar("نجاح", "تمت إضافة المنتج لمتجر ستورم بنجاح", backgroundColor: Colors.green, colorText: Colors.white);

      // تفريغ الحقول بعد الإضافة
      titleArController.clear();
      priceController.clear();
      imageController.clear();
    } catch (e) {
      Get.snackbar("خطأ", "حدث خطأ أثناء الحفظ: $e", backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Widget _buildInputFields(TextEditingController controller, String label, IconData icon, {bool isNumber = false}) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      textAlign: TextAlign.right, // ليدعم اللغة العربية بشكل صحيح
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.red),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.red, width: 2), borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}