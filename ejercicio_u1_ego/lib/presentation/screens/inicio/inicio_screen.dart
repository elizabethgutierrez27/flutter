import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:ejercicio_u1_ego/domain/entities/producto.dart';
import 'package:go_router/go_router.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Producto> productos = [
      Producto(
        nombre: 'Auriculares Bluetooth',
        descripcion: 'Sonido envolvente y batería de larga duración.',
        precio: 35.99,
        tipoEnvio: 'Gratis',
        imagenUrl: 'https://picsum.photos/id/1025/300/200',
      ),
      Producto(
        nombre: 'Mochila Urbana',
        descripcion: 'Ideal para la universidad o el trabajo diario.',
        precio: 45.00,
        tipoEnvio: 'Express',
        imagenUrl: 'https://picsum.photos/id/1041/300/200',
      ),
      Producto(
        nombre: 'Lámpara LED Decorativa',
        descripcion: 'Ilumina tu espacio con estilo moderno.',
        precio: 22.50,
        tipoEnvio: 'Estándar',
        imagenUrl: 'https://picsum.photos/id/1062/300/200',
      ),
      Producto(
        nombre: 'Termo Inteligente',
        descripcion: 'Controla la temperatura de tu bebida.',
        precio: 29.90,
        tipoEnvio: 'Gratis',
        imagenUrl: 'https://picsum.photos/id/1050/300/200',
      ),
    ];

    final List<Map<String, String>> carouselContent = [
      {
        'image': 'https://picsum.photos/id/1043/800/300',
        'title': 'Tecnología',
        'caption': 'Innovaciones que transforman tu día.',
      },
      {
        'image': 'https://picsum.photos/id/1057/800/300',
        'title': 'Estilo de Vida',
        'caption': 'Lo mejor para tu rutina diaria.',
      },
      {
        'image': 'https://picsum.photos/id/1067/800/300',
        'title': 'Decoración',
        'caption': 'Dale vida a tus espacios.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        backgroundColor: Colors.pink
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: 200,
              autoPlay: true,
              enlargeCenterPage: true,
              aspectRatio: 16 / 9,
            ),
            items: carouselContent.map((item) {
              return Builder(
                builder: (BuildContext context) {
                  return Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(item['image']!),
                          ),
                        ),
                        width: double.infinity,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black.withOpacity(0.6),
                              Colors.transparent
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 16,
                        right: 16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['title']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item['caption']!,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () {},
                              child: const Text('Ver más'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          const Text(
            'Productos Destacados',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: productos.length,
            itemBuilder: (context, index) {
              final producto = productos[index];
              return Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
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
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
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
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '\$${producto.precio.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.deepOrange,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                  },
                                  icon: const Icon(Icons.add_shopping_cart),
                                  tooltip: 'Agregar al carrito',
                                ),
                              ],
                            ),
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
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ],
      ),

     bottomNavigationBar: BottomNavigationBar(
      currentIndex: 0, 
      onTap: (index) {
        if (index == 1) {
          context.go('/explorar');
        } else if (index == 2) {
          context.go('/perfil');
        }
        
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Inicio',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.explore),
          label: 'Explorar',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Perfil',
        ),
      ],
    ),


    );
  }
}
