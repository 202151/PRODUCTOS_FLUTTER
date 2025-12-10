import 'package:cloud_firestore/cloud_firestore.dart';

class ProductosService {
  final CollectionReference productosRef = FirebaseFirestore.instance
      .collection('productos');

  /// 🟣 Obtener TODOS los productos
  Future<List<Map<String, dynamic>>> obtenerProductos() async {
    final QuerySnapshot snapshot = await productosRef.get();

    return snapshot.docs.map((doc) {
      return {"id": doc.id, ...doc.data() as Map<String, dynamic>};
    }).toList();
  }

  /// 🟢 Agregar un producto
  Future<void> agregarProducto({
    required String descripcion,
    required double precio,
    required int stock,
    required String urlImagen,
  }) async {
    await productosRef.add({
      "descripcion": descripcion,
      "precio": precio,
      "stock": stock,
      "urlimagen": urlImagen,
    });
  }

  /// 🟠 Actualizar un producto existente
  Future<void> actualizarProducto({
    required String id,
    required String descripcion,
    required double precio,
    required int stock,
    required String urlImagen,
  }) async {
    await productosRef.doc(id).update({
      "descripcion": descripcion,
      "precio": precio,
      "stock": stock,
      "urlimagen": urlImagen,
    });
  }

  /// 🔴 Eliminar un producto por id
  Future<void> eliminarProducto(String id) async {
    await productosRef.doc(id).delete();
  }
}
