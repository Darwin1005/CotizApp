import 'package:cotiza_app/data/client_service.dart';
import 'package:cotiza_app/model/client_model.dart';
import 'package:flutter/material.dart';

class ClientViewModel extends ChangeNotifier {
  final ClientService _service = ClientService();
  Stream<List<ClientModel>> get clients => _service.getClients();

  Future<void> addClient({
    required String name,
    required String email,
    required String phone,
  }) async {
    final client = ClientModel(
      id: '',
      name: name,
      email: email,
      phone: phone,
      createdAt: DateTime.now(),
    );
    await _service.addClient(client);
    notifyListeners();
  }

  Future<void> updateClient(ClientModel client) async {
    await _service.updateClient(client);
  }

  Future<void> deleteClient(String id) async {
    await _service.deleteClient(id);
  }
}
