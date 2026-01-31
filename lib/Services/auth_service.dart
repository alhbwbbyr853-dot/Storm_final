import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {
  // تعريف متغير لمراقبة حالة المستخدم (هل هو مسجل دخول أم لا)
  late Rx<User?> _user;
  FirebaseAuth auth = FirebaseAuth.instance;

  @override
  void onInit() {
    super.onInit();
    // ربط المتغير بحالة المستخدم في فايربيس
    _user = Rx<User?>(auth.currentUser);
    _user.bindStream(auth.userChanges());

    // توجيه المستخدم تلقائياً (إذا مسجل يذهب للرئيسية، إذا لا يدخل)
    ever(_user, _initialScreen);
  }

  _initialScreen(User? user) {
    if (user == null) {
      Get.offAllNamed('/login');
    } else {
      Get.offAllNamed('/home');
    }
  }

  // دالة إنشاء حساب جديد
  Future<void> signUp(String email, String password) async {
    try {
      await auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } catch (e) {
      Get.snackbar(
          "خطأ في التسجيل", e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }

  // دالة تسجيل الدخول
  Future<void> login(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      Get.snackbar("خطأ في الدخول", "تأكد من البيانات المدخلة",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar("خطأ في الدخول", "تأكد من البيانات المدخلة",
          snackPosition: SnackPosition.BOTTOM);
    }
  }
}