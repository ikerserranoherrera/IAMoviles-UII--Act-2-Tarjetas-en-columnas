import 'package:flutter/material.dart';

void main() => runApp(const CarlsJrMenuPropioApp());

class CarlsJrMenuPropioApp extends StatelessWidget {
  const CarlsJrMenuPropioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Menú Personalizado Carl's Jr.",
      theme: ThemeData(
        // Estética Carl's Jr: Fondo Negro Profundo
        scaffoldBackgroundColor: const Color(0xFF111111), 
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF111111),
          foregroundColor: Color(0xFFFFC107), // Amarillo Vibrante
          centerTitle: true,
          elevation: 0,
          titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1.5),
        ),
      ),
      home: const ListaCategoriasPropias(),
    );
  }
}

class ListaCategoriasPropias extends StatelessWidget {
  const ListaCategoriasPropias({super.key});

  @override
  Widget build(BuildContext context) {
    // --- AQUÍ INSERTAS TUS PROPIAS IMÁGENES Y TEXTOS ---
    // Reemplaza las URLs de 'imagen' por tus enlaces directos (.png o .jpg)
    final List<Map<String, String>> misCategorias = [
      {
        "titulo": "HAMBURGUESAS",
        "sub": "Charbroiled Burgers Premium",
        "imagen": "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=400&auto=format&fit=crop", // Imagen de Hamburguesa real
      },
      {
        "titulo": "BEBIDAS",
        "sub": "Refrescos y Malteadas Frías",
        "imagen": "https://images.unsplash.com/photo-1551024709-8f23befc6f87?q=80&w=400&auto=format&fit=crop", // Imagen de Malteada real
      },
      {
        "titulo": "CARRITO",
        "sub": "Revisa tu pedido actual",
        "imagen": "https://images.unsplash.com/photo-1557821552-17105176677c?q=80&w=400&auto=format&fit=crop", // Imagen de Carrito de compras
      },
      {
        "titulo": "CONTACTO",
        "sub": "Ubicaciones y Soporte",
        "imagen": "https://images.unsplash.com/photo-1587560699334-cc4ff634909a?q=80&w=400&auto=format&fit=crop", // Imagen de Teléfono/Contacto
      },
      {
        "titulo": "INICIO",
        "sub": "Página Principal del Menú",
        "imagen": "https://images.unsplash.com/photo-1551782450-a2132b4ba21d?q=80&w=400&auto=format&fit=crop", // Imagen de Restaurante/Fachada
      },
      {
        "titulo": "PROMOCIONES",
        "sub": "Ofertas Exclusivas del Mes",
        "imagen": "https://raw.githubusercontent.com/ikerserranoherrera/imagebes-para-flutter-6I-11-02-26/refs/heads/main/Act12aaa.webp", // Imagen de Oferta/Descuento
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("MENÚ EXCLUSIVO"),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650), // Diseño responsivo para Web
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            itemCount: misCategorias.length,
            itemBuilder: (context, index) {
              final categoria = misCategorias[index];
              return Card(
                color: Colors.white,
                elevation: 6,
                margin: const EdgeInsets.only(bottom: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: InkWell( // Añade efecto visual al tocar
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Seleccionaste ${categoria['titulo']}")),
                    );
                  },
                  borderRadius: BorderRadius.circular(15),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // --- BLOQUE DE IMAGEN (Inserción Propia) ---
                        Container(
                          width: 130, // Ancho fijo para la imagen
                          decoration: BoxDecoration(
                            color: Colors.grey[100], // Fondo suave para cuando carga la imagen
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(15),
                              bottomLeft: Radius.circular(15),
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(15),
                              bottomLeft: Radius.circular(15),
                            ),
                            child: Image.network(
                              categoria['imagen']!,
                              fit: BoxFit.cover, // Llena el espacio manteniendo proporción
                              // Indicador de carga para Web/Móvil
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const Center(child: CircularProgressIndicator(color: Color(0xFFFFC107)));
                              },
                              // Imagen de error si el link está roto
                              errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                            ),
                          ),
                        ),
                        
                        // --- BLOQUE DE TEXTO (Título y Subtítulo) ---
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  categoria['titulo']!,
                                  style: const TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF111111),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  categoria['sub']!,
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.grey[700],
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        
                        // Icono decorativo de flecha amarilla
                        const Icon(Icons.arrow_forward_ios, color: Color(0xFFFFC107), size: 18),
                        const SizedBox(width: 15),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}