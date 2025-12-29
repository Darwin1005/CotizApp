import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cotiza_app/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class AuthFirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<void> registerUser({
    required String email,
    required String password,
    required UserModel user,
    required File firma,
  }) async {
    // guardar usuario en autentication de firebase
    UserCredential credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final uid = credential.user!.uid;

    // guardar la firma en firebase storage
    final ref = _storage.ref().child('firma/$uid/firma.png');
    await ref.putFile(firma);
    final firmaUrl = await ref.getDownloadURL();

    // guardar los demas datos en firestore database
    await _firestore.collection('users').doc(uid).set({
      ...user.toMap(),
      'firmaUrl': firmaUrl,
      'uid': uid,
    });
  }

  Future<void> login({required String email, required String password}) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
