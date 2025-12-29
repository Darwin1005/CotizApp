import 'package:cotiza_app/screens/home/client/client_form.dart';
import 'package:cotiza_app/screens/components/custom_drawer.dart';
import 'package:flutter/material.dart';
import '../../../viewmodel/client_viewmodel.dart';
import '../../../model/client_model.dart';

class ClienteScreen extends StatefulWidget {
  const ClienteScreen({super.key});

  @override
  State<ClienteScreen> createState() => _ClienteScreenState();
}

class _ClienteScreenState extends State<ClienteScreen> {
  late final ClientViewModel vm;
  String _search = '';
  bool _isSearching = false;
  @override
  void initState() {
    super.initState();
    vm = ClientViewModel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(
        currentRoute: ModalRoute.of(context)!.settings.name!,
      ),
      appBar: AppBar(
        title: _isSearching
            ?
              // TextField mas pequeño que el de la appbar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: SizedBox(
                  height: 42,
                  child: TextField(
                    onChanged: (value) {
                      setState(() => _search = value.toLowerCase());
                    },
                    decoration: InputDecoration(
                      hintText: 'Buscar cliente',

                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              )
            : Text('Clientes'),

        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                _search = '';
              });
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: SingleChildScrollView(
                  child: ClientForm(
                    onSave: (name, email, phone) {
                      vm.addClient(name: name, email: email, phone: phone);
                      Navigator.pop(context);
                    },
                  ),
                ),
              );
            },
          );
        },
        child: const Icon(Icons.person_add),
      ),
      body: StreamBuilder<List<ClientModel>>(
        stream: vm.clients,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final clients = snapshot.data!;

          final filteredClients = clients.where((c) {
            return c.name.toLowerCase().contains(_search) ||
                c.email.toLowerCase().contains(_search);
          }).toList();

          if (clients.isEmpty) {
            return const Center(child: Text('No hay clientes'));
          }
          if (filteredClients.isEmpty) {
            return const Center(child: Text('No se encontraron clientes'));
          }

          return ListView.builder(
            itemCount: filteredClients.length,
            itemBuilder: (_, i) {
              final client = filteredClients[i];

              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 187, 175, 255),
                    child: Text(
                      client.name.substring(0, 1).toUpperCase(),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Text(
                    client.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(client.email),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.edit_outlined,
                          color: Color.fromARGB(255, 25, 0, 255),
                        ),
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (_) => Padding(
                              padding: EdgeInsets.only(
                                bottom: MediaQuery.of(
                                  context,
                                ).viewInsets.bottom,
                              ),
                              child: SingleChildScrollView(
                                child: ClientForm(
                                  client: client,
                                  onSave: (name, email, phone) {
                                    vm.updateClient(
                                      ClientModel(
                                        id: client.id,
                                        name: name,
                                        email: email,
                                        phone: phone,
                                        createdAt: client.createdAt,
                                      ),
                                    );
                                    Navigator.pop(context);
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.redAccent,
                        ),
                        onPressed: () {
                          _confirmDelete(client);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _confirmDelete(ClientModel client) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar cliente'),
        content: Text('¿Estás seguro de eliminar a ${client.name}?'),
        actions: [
          TextButton(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text(
              'Eliminar',
              style: TextStyle(color: Colors.white),
            ),
            onPressed: () {
              vm.deleteClient(client.id);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
