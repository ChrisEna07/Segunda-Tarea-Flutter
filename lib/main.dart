import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Componentes de Computadora',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Habilita Material Design 3
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Componentes de PC',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue.shade700,
        elevation: 3, // Sombra suave para la app bar
      ),
      backgroundColor: Colors.grey.shade50, // Fondo gris muy claro
      body: const Center(
        child: ComponentCard(), // Nuestra card personalizada centrada
      ),
    );
  }
}

class ComponentCard extends StatelessWidget {
  const ComponentCard({super.key});

  // Método para mostrar el SnackBar
  void _showSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          '✅ Has seleccionado una Memoria RAM',
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.blue.shade600,
        behavior: SnackBarBehavior.floating, // SnackBar flotante
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // Bordes redondeados
        ),
        duration: const Duration(seconds: 2), // Duración de 2 segundos
        action: SnackBarAction(
          label: 'Cerrar',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      // Diseño moderno de la Card
      elevation: 8, // Sombra más pronunciada
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16), // Bordes muy redondeados
      ),
      shadowColor: Colors.blue.withOpacity(0.3), // Color de la sombra
      child: InkWell(
        // Detecta el toque y muestra efecto visual
        onTap: () => _showSnackBar(context), // Al tocar, muestra SnackBar
        borderRadius: BorderRadius.circular(16), // Mismo radio que la Card
        splashColor: Colors.blue.withOpacity(0.2), // Color del efecto splash
        highlightColor: Colors.blue.withOpacity(
          0.1,
        ), // Color al mantener presionado
        child: Container(
          width: 280, // Ancho fijo para la card
          padding: const EdgeInsets.all(24), // Espaciado interno generoso
          child: Column(
            mainAxisSize: MainAxisSize.min, // Ocupa solo el espacio necesario
            children: [
              // Imagen del componente
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50, // Fondo azul muy suave
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.blue.shade100, // Borde sutil
                    width: 2,
                  ),
                ),
                child: const Icon(
                  Icons.memory, // Icono de memoria (puedes usar una imagen)
                  size: 60,
                  color: Colors.blue, // Color del icono
                ),
              ),

              const SizedBox(height: 20), // Espacio entre imagen y texto
              // Título del componente
              const Text(
                'Memoria RAM',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue, // Color azul para el título
                ),
              ),

              const SizedBox(height: 12), // Espacio pequeño
              // Descripción del componente
              const Text(
                'DDR4 8GB - 3200MHz\nMemoria de acceso aleatorio',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey, // Color gris para la descripción
                  height: 1.4, // Interlineado
                ),
                textAlign: TextAlign.center, // Texto centrado
              ),

              const SizedBox(height: 8), // Espacio pequeño al final
              // Indicador de que es interactivo
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.touch_app, // Icono de toque
                    size: 16,
                    color: Colors.blue,
                  ),
                  SizedBox(width: 6),
                  Text(
                    'Toca para seleccionar',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
