import 'package:cloud_firestore/cloud_firestore.dart';

class MarketplaceFirestoreService {
  MarketplaceFirestoreService(this._firestore);

  final FirebaseFirestore _firestore;

  Stream<QuerySnapshot<Map<String, dynamic>>> featuredProducts() {
    return _firestore
        .collection('products')
        .where('isFeatured', isEqualTo: true)
        .where('status', isEqualTo: 'approved')
        .limit(20)
        .snapshots();
  }

  Future<void> addToCart({
    required String userId,
    required String productId,
    required int quantity,
  }) {
    return _firestore
        .collection('carts')
        .doc(userId)
        .collection('items')
        .doc(productId)
        .set({'quantity': quantity, 'updatedAt': FieldValue.serverTimestamp()}, SetOptions(merge: true));
  }
}
