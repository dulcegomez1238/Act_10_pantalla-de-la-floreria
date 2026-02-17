import 'package:flutter/material.dart';

void main() {
  runApp(const FloreriaApp());
}

class FloreriaApp extends StatelessWidget {
  const FloreriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Floreria Firebase',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: const FloreriaHome(),
    );
  }
}

class FloreriaHome extends StatelessWidget {
  const FloreriaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Floreria",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          // 3 líneas de menú a la derecha arriba
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // Círculo dentro de otro círculo con imagen
            Center(
              child: Container(
                padding: const EdgeInsets.all(10), // Espacio para el círculo exterior
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.pinkAccent, width: 2),
                ),
                child: const CircleAvatar(
                  radius: 70,
                  backgroundColor: Colors.transparent,
                  backgroundImage: NetworkImage('https://images.unsplash.com/photo-1519378058457-4c29a0a2efac?q=80&w=400'),
                ),
              ),
            ),

            const SizedBox(height: 15),
            const Text(
              "Catalogo",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
            ),

            const SizedBox(height: 20),

            // Rectángulo mediano "Inicio" con flecha
            Container(
              width: 180,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("inicio", style: TextStyle(color: Colors.black, fontSize: 18)),
                  Icon(Icons.keyboard_arrow_down, color: Colors.black),
                ],
              ),
            ),

            const SizedBox(height: 40), // Espacio solicitado

            // Sección de productos con rectángulos e iconos grandes
            _buildProductCard("Girasoles", Icons.filter_vintage, Colors.orange),
            _buildProductCard("Tulipanes", Icons.local_florist, Colors.pink),
            _buildProductCard("Rosas Rojas", Icons.favorite, Colors.red),
            
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // Widget para crear los rectángulos de productos
  Widget _buildProductCard(String texto, IconData icono, Color colorIcono) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            texto,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 15),
          Icon(
            icono,
            size: 80, // Icono grande como pediste
            color: colorIcono,
          ),
        ],
      ),
    );
  }
}