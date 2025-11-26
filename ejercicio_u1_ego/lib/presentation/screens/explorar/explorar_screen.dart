import 'package:flutter/material.dart';
import 'package:ejercicio_u1_ego/domain/entities/producto.dart';
import 'package:go_router/go_router.dart';

class ExplorarScreen extends StatelessWidget {
  const ExplorarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Producto> productos = [
      Producto(
        nombre: 'Blusa Casual',
        descripcion: 'Blusa cómoda de lino para uso diario.',
        precio: 24.99,
        tipoEnvio: 'Gratis',
        imagenUrl: 'https://picsum.photos/id/1021/300/200',
      ),
      Producto(
        nombre: 'Mochila Urbana',
        descripcion: 'Ideal para llevar tu laptop y accesorios.',
        precio: 39.99,
        tipoEnvio: 'Express',
        imagenUrl: 'https://picsum.photos/id/1025/300/200',
      ),
      Producto(
        nombre: 'Lentes de Sol',
        descripcion: 'Protección UV con diseño moderno.',
        precio: 29.99,
        tipoEnvio: 'Gratis',
        imagenUrl: 'https://picsum.photos/id/1020/300/200',
      ),
      Producto(
        nombre: 'Audífonos Inalámbricos',
        descripcion: 'Conexión Bluetooth y sonido envolvente.',
        precio: 59.99,
        tipoEnvio: 'Estándar',
        imagenUrl: 'https://picsum.photos/id/1032/300/200',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorar'),
        backgroundColor: Colors.pink
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: productos.length,
          itemBuilder: (context, index) =>
              ProductoCard(producto: productos[index]),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // índice de Explorar
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/inicio');
              break;
            case 1:
              // ya estamos en explorar
              break;
            case 2:
              context.go('/perfil');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: 'Explorar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

class ProductoCard extends StatelessWidget {
  final Producto producto;

  const ProductoCard({Key? key, required this.producto}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              producto.imagenUrl,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    producto.nombre,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    producto.descripcion,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${producto.precio.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                  Row(
                    children: [
                      Chip(
                        label: Text(
                          producto.tipoEnvio == 'Gratis'
                              ? 'Envío Gratis'
                              : 'Envío Rápido',
                          style: const TextStyle(fontSize: 10),
                        ),
                        backgroundColor: producto.tipoEnvio == 'Gratis'
                            ? Colors.green.shade100
                            : Colors.orange.shade100,
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart),
                        onPressed: () {
                          // Acción agregar carrito
                        },
                      )
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
