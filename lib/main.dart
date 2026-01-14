import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Modelo de Actor
class Actor {
  final String nombre;
  final String apellido;
  final String urlImagen;

  Actor({
    required this.nombre,
    required this.apellido,
    required this.urlImagen,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista Horizontal de Actores',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ListaActoresScreen(),
    );
  }
}

class ListaActoresScreen extends StatelessWidget {
  const ListaActoresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de actores iraníes con imágenes de internet
    final List<Actor> actores = [
      Actor(
        nombre: 'Golshifteh',
        apellido: 'Farahani',
        urlImagen: 'https://picsum.photos/400/600?random=1',
      ),
      Actor(
        nombre: 'Navid',
        apellido: 'Mohammadzadeh',
        urlImagen: 'https://picsum.photos/400/600?random=2',
      ),
      Actor(
        nombre: 'Taraneh',
        apellido: 'Alidoosti',
        urlImagen: 'https://picsum.photos/400/600?random=3',
      ),
      Actor(
        nombre: 'Shahab',
        apellido: 'Hosseini',
        urlImagen: 'https://picsum.photos/400/600?random=4',
      ),
      Actor(
        nombre: 'Leila',
        apellido: 'Hatami',
        urlImagen: 'https://picsum.photos/400/600?random=5',
      ),
      Actor(
        nombre: 'Peyman',
        apellido: 'Moaadi',
        urlImagen: 'https://picsum.photos/400/600?random=6',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        elevation: 0,
        title: const Text(
          'HomePage',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título
              const Text(
                'Best Iranian Actors\nand Actresses',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              // Fecha
              Text(
                'March 2020',
                style: TextStyle(fontSize: 14, color: Colors.grey[400]),
              ),
              const SizedBox(height: 40),
              // Lista horizontal de actores
              SizedBox(
                height: 350,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: actores.length,
                  itemBuilder: (context, index) {
                    return _ActorCard(actor: actores[index]);
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      // Barra de navegación inferior
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            label: 'Booking',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'List'),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Widget para cada tarjeta de actor
class _ActorCard extends StatelessWidget {
  final Actor actor;

  const _ActorCard({required this.actor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          // Imagen ovalada del actor
          Container(
            width: 180,
            height: 260,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              image: DecorationImage(
                image: NetworkImage(actor.urlImagen),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 15),
          // Nombre del actor
          Text(
            actor.nombre,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          // Apellido del actor
          Text(
            actor.apellido,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
