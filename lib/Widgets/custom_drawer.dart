import 'package:Storm/views/AddProduct.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:Storm/Controllers/ThmeController.dart';
import 'package:Storm/views/mange_product.dart';
class CustomDrawer extends StatelessWidget {
  final Thmecontroller thmecontroller =Get.put(Thmecontroller());
  final User? user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF121212), // خلفية سوداء فخمة
        child: Column(
          children: [
            // الـ Header الخاص بكِ
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.red[700]),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 50, color: Colors.red),
              ),
              accountName: Text( user?.displayName??"مستخدم ستورم", style:  TextStyle(fontWeight: FontWeight.bold)),
              accountEmail: Text(user?.email??"no-email@example.com"),
            ),

            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // استخدام .tr لتحويل الكلام بناءً على ملف الترجمة لديكِ
                  _buildMenuItem(Icons.home_outlined, 'home'.tr, () => Get.back()),
                  _buildMenuItem(Icons.shopping_cart_outlined, 'cart'.tr, () => Get.toNamed('/cart')),
                  _buildMenuItem(Icons.login_outlined, 'login'.tr, () => Get.toNamed('/login')),
                  _buildMenuItem(Icons.add, 'add'.tr, () => Get.to(()=>AddProductScreen()),),
                  _buildMenuItem(
                      Icons.settings_suggest_outlined,
                      'mangement'.tr,
                          () => Get.to(() => ManageProductsScreen())
                  ),
                  const Divider(color: Colors.white24, indent: 20, endIndent: 20),

                  // قسم الإعدادات
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('settings'.tr, style: const TextStyle(color: Colors.grey, fontSize: 13)),

                        // زر الوضع الداكن - يعمل الآن فوراً
                        Obx(()=>SwitchListTile( title: Text('dark_mode'.tr, style: const TextStyle(color: Colors.white)),
                            value: thmecontroller.isDarkMod.value, onChanged: (value){
                          thmecontroller.togglTheme(value);
                            },
                        activeColor: Colors.red,
                        activeTrackColor: Colors.red.withOpacity(0.5),)

                        ),

                        // أزرار تغيير اللغة
                        _buildLanguageItem("العربية", () {
                          Get.updateLocale(const Locale('ar'));
                          Get.back(); // إغلاق القائمة لتحديث الواجهة
                        }),
                        _buildLanguageItem("English", () {
                          Get.updateLocale(const Locale('en'));
                          Get.back();
                        }),
                      ],
                    ),
                  ),

                  const Divider(color: Colors.white24, indent: 20, endIndent: 20),

                  // نبذة عن المطورة (بصمتكِ الخاصة)
                  _buildDeveloperCard(),

                  const SizedBox(height: 10),

                  _buildMenuItem(Icons.logout, 'logout'.tr, () async {
                    await FirebaseAuth.instance.signOut();
                    Get.offAllNamed('/login');
                  }, isLogout: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة بناء عناصر القائمة
  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap, {bool isLogout = false}) {
    return ListTile(
      leading: Icon(icon, color: isLogout ? Colors.redAccent : Colors.red, size: 24),
      title: Text(title, style: const TextStyle(color: Colors.white70, fontSize: 15)),
      onTap: onTap,
    );
  }

  // دالة بناء خيارات اللغة
  Widget _buildLanguageItem(String lang, VoidCallback onTap) {
    return ListTile(
      title: Text(lang, style: const TextStyle(color: Colors.white)),
      trailing: const Icon(Icons.language, color: Colors.white54, size: 20),
      onTap: onTap,
    );
  }

  // كارت نبذة المطورة
  Widget _buildDeveloperCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.red.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
              "عن المطورة",
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 14)
          ),
          SizedBox(height: 8),
          Text(
            "تم تطوير هذا التطبيق بواسطة المبرمجة [عبير علي الهبوب]، متخصصة في بناء تطبيقات فلاتر العصرية ",
            style: TextStyle(color: Colors.white70, fontSize: 11, height: 1.4),
          ),
        ],
      ),
    );
  }
}