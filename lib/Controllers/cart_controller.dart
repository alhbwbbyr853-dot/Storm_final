import 'package:Storm/models/cart_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '/models/cart_model.dart';
import '../models/product_model.dart';

class CartController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  String? get uid => FirebaseAuth.instance.currentUser?.uid;

  var cartItems = <ProductModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchCartItems();
    super.onInit();
  }

  void fetchCartItems() {
    if (uid == null) return;

    isLoading.value = true;
    _db
        .collection('users')
        .doc(uid)
        .collection('cart')
        .snapshots()
        .listen((snapshot) {
      cartItems.value = snapshot.docs
          .map((doc) => ProductModel.fromFirestore(doc,null))
          .toList();

      isLoading.value = false;
    });
  }
// حساب مجموع أسعار جميع المنتجات في السلة
  /*int get totalPrice {
    int total = 0;
    for (var item in cartItems) {
      total += item.price; // لاحقاً يمكن ضربها في quantity إذا أضفت الحقل
    }
    return total;
  }
*/

  Future<void> addToCart(ProductModel product) async {
    if (uid == null) return;

    await _db
        .collection('users')
        .doc(uid)
        .collection('cart')
        .doc(product.id)
        .set(product.toJson());
  }

  Future<void> removeFromCart(String productId) async {
    if (uid == null) return;

    await _db
        .collection('users')
        .doc(uid)
        .collection('cart')
        .doc(productId)
        .delete();
  }
  void increaseQuantity(ProductModel item){
    item.quantity++;
    cartItems.refresh();
    //updateDatabaseQuantity(item);
  }
  void decreaseQuantity(ProductModel item){
    if(item.quantity>1){
      item.quantity--;
      cartItems.refresh();
      //updateDatabaseQuantity(item);
    }

  }
  double get totalCartPrice => cartItems.fold(0,(sum, item)=>sum+item.totalPrice);
}
