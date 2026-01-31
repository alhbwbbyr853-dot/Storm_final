import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class ManageProductsScreen extends StatelessWidget {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("إدارة المنتجات"),
        backgroundColor: Colors.red[700],
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        // جلب المنتجات من مجموعة products
        stream: _db.collection('products').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text("حدث خطأ ما"));
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var doc = snapshot.data!.docs[index];
              var data = doc.data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                color: const Color(0xFF1E1E1E),
                child: ListTile(
                  leading: Image.network(
                    data['image'] ?? '',
                    width: 50,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                  ),
                  title: Text(data['titleAr'] ?? 'بدون اسم', style: const TextStyle(color: Colors.white)),
                  subtitle: Text("${data['price']} YER", style: const TextStyle(color: Colors.redAccent)),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_sweep, color: Colors.redAccent, size: 28),
                    onPressed: () => _confirmDelete(doc.id, data['titleAr']),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // نافذة تأكيد الحذف لضمان عدم الحذف بالخطأ
  void _confirmDelete(String productId, String productName) {
    Get.defaultDialog(
      title: "تأكيد الحذف",
      middleText: "هل أنتِ متأكدة من حذف $productName نهائياً من المتجر؟",
      textConfirm: "نعم، احذف",
      textCancel: "إلغاء",
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () async {
        await _db.collection('products').doc(productId).delete();
        Get.back(); // إغلاق الدايلوج
        Get.snackbar("نجاح", "تم حذف المنتج بنجاح", backgroundColor: Colors.green, colorText: Colors.white);
      },
    );
  }
}

