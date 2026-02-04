import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String _collectionName = 'products';

  // Get products stream
  Stream<List<Product>> getProducts() {
    return _db
        .collection(_collectionName)
        .orderBy('addedDate', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Product.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  // Get single product
  Future<Product?> getProduct(String id) async {
    try {
      DocumentSnapshot doc = await _db.collection(_collectionName).doc(id).get();
      if (doc.exists) {
        return Product.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      throw 'Error getting product: $e';
    }
  }

  // Add product
  Future<void> addProduct(Product product) async {
    try {
      await _db.collection(_collectionName).add(product.toMap());
    } catch (e) {
      throw 'Error adding product: $e';
    }
  }

  // Update product
  Future<void> updateProduct(Product product) async {
    try {
      if (product.id == null) {
        throw 'Product ID is required for update';
      }
      await _db
          .collection(_collectionName)
          .doc(product.id)
          .update(product.toMap());
    } catch (e) {
      throw 'Error updating product: $e';
    }
  }

  // Delete product
  Future<void> deleteProduct(String id) async {
    try {
      await _db.collection(_collectionName).doc(id).delete();
    } catch (e) {
      throw 'Error deleting product: $e';
    }
  }

  // Get product count
  Future<int> getProductCount() async {
    try {
      QuerySnapshot snapshot = await _db.collection(_collectionName).get();
      return snapshot.size;
    } catch (e) {
      return 0;
    }
  }
}
