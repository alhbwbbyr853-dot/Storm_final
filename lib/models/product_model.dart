import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String titlAr;
  final double price;
  final String image;
   int quantity;

  ProductModel({
    required this.id,
    required this.titlAr,
    required this.price,
    required this.image,
    required this.quantity
  });
  double get totalPrice => price * quantity;
  factory ProductModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> snapshot,
      SnapshotOptions? options,
      ) {
    final data = snapshot.data()!;
    return ProductModel(
      id: snapshot.id,
      titlAr: data['titlAr'] ?? '',
      price:( data['price'] ?? 0.0).toDouble(),
      image: data['image'] ?? '',
      quantity: (data['quantity'] ?? 1).toInt(),
    );

  }

  Map<String, dynamic> toJson() {
    return {
      'titlAr': titlAr,
      'price': price,
      'image': image,
    };
  }
}
