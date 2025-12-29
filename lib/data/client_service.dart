import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cotiza_app/model/client_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class ClientService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  String get _uid => _auth.currentUser!.uid;
  CollectionReference get _clientRef =>
      _firestore.collection('users').doc(_uid).collection('clients');
  // CREATE CLIENT
  Future<void> addClient(ClientModel client) async {
    await _clientRef.add(client.toMap());
  }

  // READ CLIENTS
  Stream<List<ClientModel>> getClients() {
    return _clientRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => ClientModel.fromMap(
                  doc.id,
                  doc.data() as Map<String, dynamic>,
                ),
              )
              .toList(),
        );
  }

  // UPDATE CLIENT
  Future<void> updateClient(ClientModel client) async {
    await _clientRef.doc(client.id).update(client.toMap());
  }

  // DELETE CLIENT
  Future<void> deleteClient(String id) async {
    await _clientRef.doc(id).delete();
  }
}
