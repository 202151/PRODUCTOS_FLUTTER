import 'package:flutter/material.dart';
import 'package:examen_flutter/services/productos_service.dart';

class ViewAgregarProducto extends StatefulWidget {
  final Map<String, dynamic>? producto;

  const ViewAgregarProducto({super.key, this.producto});

  @override
  State<ViewAgregarProducto> createState() => _ViewAgregarProductoState();
}

class _ViewAgregarProductoState extends State<ViewAgregarProducto> {
  final _formKey = GlobalKey<FormState>();
  final _descripcionController = TextEditingController();
  final _precioController = TextEditingController();
  final _stockController = TextEditingController();
  final _imagenController = TextEditingController();

  final ProductosService _service = ProductosService();

  @override
  void initState() {
    super.initState();

    if (widget.producto != null) {
      _descripcionController.text = widget.producto!["descripcion"] ?? "";
      _precioController.text = "${widget.producto!["precio"]}";
      _stockController.text = "${widget.producto!["stock"]}";
      _imagenController.text = widget.producto!["urlimagen"] ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.producto == null ? "Agregar Producto" : "Editar Producto",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _descripcionController,
                decoration: const InputDecoration(labelText: "Descripción"),
                validator: (v) => v!.isEmpty ? "Ingrese descripción" : null,
              ),
              TextFormField(
                controller: _precioController,
                decoration: const InputDecoration(labelText: "Precio"),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? "Ingrese precio" : null,
              ),
              TextFormField(
                controller: _stockController,
                decoration: const InputDecoration(labelText: "Stock"),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? "Ingrese stock" : null,
              ),
              TextFormField(
                controller: _imagenController,
                decoration: const InputDecoration(labelText: "URL Imagen"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final descripcion = _descripcionController.text;
                    final precio = double.parse(_precioController.text);
                    final stock = int.parse(_stockController.text);
                    final urlImagen = _imagenController.text;

                    if (widget.producto == null) {
                      await _service.agregarProducto(
                        descripcion: descripcion,
                        precio: precio,
                        stock: stock,
                        urlImagen: urlImagen,
                      );
                    } else {
                      await _service.actualizarProducto(
                        id: widget.producto!["id"],
                        descripcion: descripcion,
                        precio: precio,
                        stock: stock,
                        urlImagen: urlImagen,
                      );
                    }
                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  }
                },
                child: const Text("Guardar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
