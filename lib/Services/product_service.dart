import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductService extends GetxService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<ProductModel>> getProductsStream() {
    return _db.collection('products').snapshots().map(
          (snapshot) => snapshot.docs
          .map((doc) => ProductModel.fromFirestore(doc, null))
          .toList(),
    );
  }
}
