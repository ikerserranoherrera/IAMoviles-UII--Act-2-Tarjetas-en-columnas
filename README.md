# myapp
<img width="460" height="764" alt="image" src="https://github.com/user-attachments/assets/4931c9d8-32b8-44d2-8223-cbff91c8dcb7" />

<img width="1223" height="793" alt="image" src="https://github.com/user-attachments/assets/92377b2c-6960-43b7-9e67-57130cd1f55f" />

A new Flutter project.
##prompt
Prompt para Generar el Menú de Categorías (Estilo Cards)
Actúa como un desarrollador Senior de Flutter. Genera el código completo en un único archivo main.dart para una aplicación con estética de Carl's Jr. (Paleta de colores: Negro #111111, Amarillo #FFC107 y Blanco).

Requerimientos de Diseño:

Pantalla Principal: Un Scaffold con fondo negro y un AppBar que diga "MENÚ EXCLUSIVO" en letras amarillas, negritas y con letterSpacing.

Lista de Categorías: Utiliza un ListView.builder para mostrar 6 filas (Tarjetas).

Estructura de la Tarjeta (Card):

Color de fondo blanco y bordes redondeados (borderRadius: 15).

Debe ser un Row que contenga:

Izquierda: Un bloque de imagen (Container con ancho fijo de 130px) que use ClipRRect para redondear solo las esquinas del lado izquierdo. La imagen debe cargarse mediante Image.network con BoxFit.cover.

Centro: Un Expanded con una Column que contenga el Título (en negro, negrita, tamaño 20+) y un Subtítulo (en gris oscuro, tamaño 14-15).

Derecha: Un icono pequeño de flecha amarilla (Icons.arrow_forward_ios) para indicar navegación.

Inserción Propia de Datos: >    - Crea una lista de objetos (Mapas) llamada misCategorias que contenga las llaves: titulo, sub e imagen.

Las categorías deben ser: HAMBURGUESAS, BEBIDAS, CARRITO, CONTACTO, INICIO y PROMOCIONES.

Deja el espacio de la URL de la imagen listo para ser reemplazado por el usuario.

Optimización Web: >    - Envuelve el ListView en un Center y un ConstrainedBox con un maxWidth de 650px para que en pantallas de computadora las tarjetas no se estiren demasiado y mantengan una proporción elegante.

Detalles Pro: >    - Añade un loadingBuilder para mostrar un indicador de carga amarillo mientras las imágenes descargan.

Añade un errorBuilder para mostrar un icono de imagen rota si la URL falla.

Usa InkWell para que toda la tarjeta tenga efecto visual al hacer clic.
## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
