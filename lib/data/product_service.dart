import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cotiza_app/model/product_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProductService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  String get _uid => _auth.currentUser!.uid;
  CollectionReference get _productRef =>
      _firestore.collection('users').doc(_uid).collection('products');

  // CREATE PRODUCT
  Future<void> addProduct(ProductModel product) async {
    await _productRef.add(product.toMap());
  }

  // READ PRODUCTS
  Stream<List<ProductModel>> getProducts() {
    return _productRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => ProductModel.fromMap(
                  doc.id,
                  doc.data() as Map<String, dynamic>,
                ),
              )
              .toList(),
        );
  }

  // UPDATE PRODUCT
  Future<void> updateProduct(ProductModel product) async {
    await _productRef.doc(product.id).update(product.toMap());
  }

  // DELETE PRODUCT
  Future<void> deleteProduct(String id) async {
    await _productRef.doc(id).delete();
  }
}
