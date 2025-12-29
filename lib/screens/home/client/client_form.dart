import 'package:flutter/material.dart';
import '../../../model/client_model.dart';

class ClientForm extends StatefulWidget {
  final ClientModel? client;
  final Function(String, String, String) onSave;

  const ClientForm({super.key, this.client, required this.onSave});

  @override
  State<ClientForm> createState() => _ClientFormState();
}

class _ClientFormState extends State<ClientForm> {
  late TextEditingController nameCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController phoneCtrl;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.client?.name ?? '');
    emailCtrl = TextEditingController(text: widget.client?.email ?? '');
    phoneCtrl = TextEditingController(text: widget.client?.phone ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nameCtrl,
            decoration: const InputDecoration(labelText: 'Nombre'),
          ),
          TextField(
            controller: emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Correo'),
          ),
          TextField(
            controller: phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Teléfono'),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              widget.onSave(nameCtrl.text, emailCtrl.text, phoneCtrl.text);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}
