import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// MODELO PRODUCTO
class Producto {
  String nombre;
  String descripcion;
  String precio;
  String categoria;
  String stock;

  Producto({
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.categoria,
    required this.stock,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Productos',

      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'sans',

        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750FF)),
      ),

      home: const LoginPage(),
    );
  }
}

// LOGIN
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,

            colors: [Color(0xFF181A20), Color(0xFF1F2333), Color(0xFF6750FF)],
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),

            child: Container(
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),

                borderRadius: BorderRadius.circular(35),

                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Container(
                    padding: const EdgeInsets.all(25),

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      gradient: const LinearGradient(
                        colors: [Color(0xFF8B7CFF), Color(0xFF6750FF)],
                      ),
                    ),

                    child: const Icon(
                      Icons.lock,
                      size: 70,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Bienvenido',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Inicia sesión para continuar',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 35),

                  // EMAIL
                  TextField(
                    style: const TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      hintText: 'Correo electrónico',
                      hintStyle: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                      ),

                      prefixIcon: const Icon(Icons.email, color: Colors.white),

                      filled: true,
                      fillColor: Colors.white.withOpacity(0.08),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // PASSWORD
                  TextField(
                    obscureText: true,
                    style: const TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      hintText: 'Contraseña',
                      hintStyle: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                      ),

                      prefixIcon: const Icon(Icons.lock, color: Colors.white),

                      filled: true,
                      fillColor: Colors.white.withOpacity(0.08),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // BOTON
                  SizedBox(
                    width: double.infinity,
                    height: 60,

                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MenuPage(),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6750FF),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),

                        elevation: 10,
                      ),

                      child: const Text(
                        'Ingresar',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// MENU
class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int paginaActual = 0;

  List<Producto> productos = [];

  void agregarProducto(
    String nombre,
    String descripcion,
    String precio,
    String categoria,
    String stock,
  ) {
    setState(() {
      productos.add(
        Producto(
          nombre: nombre,
          descripcion: descripcion,
          precio: precio,
          categoria: categoria,
          stock: stock,
        ),
      );
    });
  }

  Widget obtenerPagina() {
    if (paginaActual == 0) {
      return homePage();
    }

    if (paginaActual == 1) {
      return perfilPage();
    }

    return ajustesPage();
  }

  // HOME
  Widget homePage() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,

          colors: [Color(0xFFF5F7FF), Color(0xFFE9ECFF)],
        ),
      ),

      child: productos.isEmpty
          ? const Center(
              child: Text(
                'No hay productos',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(15),

              itemCount: productos.length,

              itemBuilder: (context, index) {
                final producto = productos[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 15),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFFFFF), Color(0xFFF1F3FF)],
                    ),

                    borderRadius: BorderRadius.circular(28),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),

                  child: ListTile(
                    contentPadding: const EdgeInsets.all(20),

                    leading: Container(
                      padding: const EdgeInsets.all(15),

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),

                        gradient: const LinearGradient(
                          colors: [Color(0xFF8B7CFF), Color(0xFF6750FF)],
                        ),
                      ),

                      child: const Icon(
                        Icons.shopping_bag,
                        color: Colors.white,
                      ),
                    ),

                    title: Text(
                      producto.nombre,

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 10),

                      child: Text(
                        'Descripción: ${producto.descripcion}\n'
                        'Precio: ${producto.precio}\n'
                        'Categoría: ${producto.categoria}\n'
                        'Stock: ${producto.stock}',
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  // PERFIL
  Widget perfilPage() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,

          colors: [Color(0xFFF5F7FF), Color(0xFFE8ECFF)],
        ),
      ),

      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Container(
              padding: const EdgeInsets.all(5),

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                gradient: const LinearGradient(
                  colors: [Color(0xFF8B7CFF), Color(0xFF6750FF)],
                ),
              ),

              child: const CircleAvatar(
                radius: 60,
                backgroundColor: Colors.white,

                child: Icon(Icons.person, size: 70, color: Color(0xFF6750FF)),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Cristian',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              'cristian@gmail.com',

              style: TextStyle(color: Colors.grey.shade700, fontSize: 18),
            ),

            const SizedBox(height: 35),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),

              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(30),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                  ),
                ],
              ),

              child: const Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.phone, color: Color(0xFF6750FF)),

                      SizedBox(width: 10),

                      Text('999 999 999', style: TextStyle(fontSize: 16)),
                    ],
                  ),

                  SizedBox(height: 20),

                  Row(
                    children: [
                      Icon(Icons.location_on, color: Color(0xFF6750FF)),

                      SizedBox(width: 10),

                      Text('Lima, Perú', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // AJUSTES
  Widget ajustesPage() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,

          colors: [Color(0xFFF5F7FF), Color(0xFFE9ECFF)],
        ),
      ),

      child: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          ajustesCard(Icons.dark_mode, 'Modo Oscuro'),
          ajustesCard(Icons.language, 'Idioma'),
          ajustesCard(Icons.notifications, 'Notificaciones'),
          ajustesCard(Icons.info, 'Versión 1.0.0'),
        ],
      ),
    );
  }

  Widget ajustesCard(IconData icon, String texto) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(25),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 15),
        ],
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),

              gradient: const LinearGradient(
                colors: [Color(0xFF8B7CFF), Color(0xFF6750FF)],
              ),
            ),

            child: Icon(icon, color: Colors.white),
          ),

          const SizedBox(width: 20),

          Text(texto, style: const TextStyle(fontSize: 17)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),

      appBar: AppBar(
        elevation: 0,

        centerTitle: true,

        backgroundColor: Colors.transparent,

        title: const Text(
          'Productos',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: obtenerPagina(),

      // DOCK IOS
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(15),

        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),

        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),

          borderRadius: BorderRadius.circular(35),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,

          children: [
            navItem(Icons.home, 0),
            navItem(Icons.person, 1),
            navItem(Icons.settings, 2),

            IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },

              icon: const Icon(Icons.logout, color: Colors.red, size: 30),
            ),
          ],
        ),
      ),

      floatingActionButton: paginaActual == 0
          ? FloatingActionButton(
              elevation: 10,

              backgroundColor: const Color(0xFF6750FF),

              child: const Icon(Icons.add, color: Colors.white),

              onPressed: () {
                mostrarFormulario(context);
              },
            )
          : null,
    );
  }

  Widget navItem(IconData icon, int index) {
    final seleccionado = paginaActual == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          paginaActual = index;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),

        padding: const EdgeInsets.all(14),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),

          gradient: seleccionado
              ? const LinearGradient(
                  colors: [Color(0xFF8B7CFF), Color(0xFF6750FF)],
                )
              : null,
        ),

        child: Icon(
          icon,

          size: 28,

          color: seleccionado ? Colors.white : Colors.grey,
        ),
      ),
    );
  }

  // FORMULARIO
  void mostrarFormulario(BuildContext context) {
    final nombreController = TextEditingController();
    final descripcionController = TextEditingController();
    final precioController = TextEditingController();
    final categoriaController = TextEditingController();
    final stockController = TextEditingController();

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),

          title: const Text('Agregar Producto'),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                campo(nombreController, 'Nombre'),
                campo(descripcionController, 'Descripción'),
                campo(precioController, 'Precio'),
                campo(categoriaController, 'Categoría'),
                campo(stockController, 'Stock'),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Cancelar'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6750FF),
              ),

              onPressed: () {
                agregarProducto(
                  nombreController.text,
                  descripcionController.text,
                  precioController.text,
                  categoriaController.text,
                  stockController.text,
                );

                Navigator.pop(context);
              },

              child: const Text(
                'Guardar',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget campo(TextEditingController controller, String texto) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: TextField(
        controller: controller,

        decoration: InputDecoration(
          labelText: texto,

          filled: true,

          fillColor: const Color(0xFFF5F7FF),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
