import 'package:Storm/models/product_model.dart';

class CartModel {
  final String id; // المعرف كـ رقم صحيح
  final String title;
  final String image;
  final double price;
   int quantity;

  CartModel({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.quantity,
  });

  // تحويل البيانات القادمة من Firestore إلى كائن CartModel
  factory CartModel.fromFirestore(Map<String, dynamic> json, String docId) {
    return CartModel(
      id:json ['id'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      price: (json['price'] as num? ?? 0).toDouble(),
      quantity: json['quantity'] ?? 1,
    );
  }

  // تحويل الكائن إلى Map لرفعه إلى Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'image': image,
      'price': price,
      'quantity': quantity,
    };
  }
  double get totalPrice => price * quantity;
  factory CartModel.fromFirestor(Map<String,dynamic> data,String id){
    return CartModel(id: data['id']??'',
        title: data ['title'] ?? '',
        image: data['image'] ?? '',
        price: data ['price'] ?? '',
        quantity: data['quantity'] ?? 1);

  }
}

