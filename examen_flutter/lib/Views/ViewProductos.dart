import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:examen_flutter/services/productos_service.dart';
import 'package:examen_flutter/Views/ViewAgregarProducto.dart';

class ViewProductos extends StatefulWidget {
  const ViewProductos({super.key});

  @override
  State<ViewProductos> createState() => _ViewProductosState();
}

class _ViewProductosState extends State<ViewProductos> {
  final ProductosService _service = ProductosService();

  late Future<List<Map<String, dynamic>>> _futureProductos;

  @override
  void initState() {
    super.initState();
    _futureProductos = _service.obtenerProductos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Productos"),

        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Cerrar sesión",
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ViewAgregarProducto()),
          ).then((_) {
            // actualizar lista al volver
            setState(() {
              _futureProductos = _service.obtenerProductos();
            });
          });
        },
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder(
        future: _futureProductos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No hay productos registrados"));
          }

          final productos = snapshot.data!;

          return ListView.builder(
            itemCount: productos.length,
            itemBuilder: (context, index) {
              final p = productos[index];
              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: p["urlimagen"] != null
                      ? Image.network(
                          p["urlimagen"],
                          width: 50,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.image),
                  title: Text(p["descripcion"]),
                  subtitle: Text(
                    "Precio: S/ ${p["precio"]} | Stock: ${p["stock"]}",
                  ),
                  onLongPress: () async {
                    final opcion = await showModalBottomSheet<String>(
                      context: context,
                      builder: (context) {
                        return SafeArea(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                leading: const Icon(Icons.edit),
                                title: const Text('Editar'),
                                onTap: () => Navigator.pop(context, 'editar'),
                              ),
                              ListTile(
                                leading: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                title: const Text('Eliminar'),
                                onTap: () => Navigator.pop(context, 'eliminar'),
                              ),
                            ],
                          ),
                        );
                      },
                    );

                    if (!mounted) return;

                    if (opcion == 'editar') {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ViewAgregarProducto(producto: p),
                        ),
                      );

                      setState(() {
                        _futureProductos = _service.obtenerProductos();
                      });
                    } else if (opcion == 'eliminar') {
                      final confirmar = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Confirmar eliminación'),
                          content: Text(
                            '¿Desea eliminar el producto "${p["descripcion"]}"?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancelar'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Eliminar'),
                            ),
                          ],
                        ),
                      );

                      if (confirmar == true) {
                        await _service.eliminarProducto(p['id']);
                        if (!mounted) return;
                        setState(() {
                          _futureProductos = _service.obtenerProductos();
                        });
                      }
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
