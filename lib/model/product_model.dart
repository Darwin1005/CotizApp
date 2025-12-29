// id
// nombre
// codigo
// precio
// imagen
// stock
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String name;
  final String code;
  final double price;
  final String image;
  final int stock;
  final DateTime createdAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.code,
    required this.price,
    required this.image,
    required this.stock,
    required this.createdAt,
  });

  factory ProductModel.fromMap(String id, Map<String, dynamic> map) {
    return ProductModel(
      id: id,
      name: map['name'],
      code: map['code'],
      price: map['price'],
      image: map['image'],
      stock: map['stock'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'code': code,
      'price': price,
      'image': image,
      'stock': stock,
      'createdAt': Timestamp.now(),
    };
  }
}
