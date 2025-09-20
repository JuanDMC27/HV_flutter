import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Acerca de"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                "https://cdn-icons-png.flaticon.com/512/3135/3135715.png", // Aquí puedes poner tu foto o un logo
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Hoja de Vida App",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Aplicación creada en Flutter para gestionar y mostrar "
              "información personal, estudios y experiencia laboral.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 30),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 3,
              child: ListTile(
                leading: const Icon(Icons.person, color: Colors.indigo),
                title: const Text("Desarrollador"),
                subtitle: const Text("Juan David Miranda"),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 3,
              child: ListTile(
                leading: const Icon(Icons.email, color: Colors.indigo),
                title: const Text("Correo"),
                subtitle: const Text("juand_mirandac@gmail.com"),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 3,
              child: ListTile(
                leading: const Icon(Icons.code, color: Colors.indigo),
                title: const Text("Versión"),
                subtitle: const Text("1.0.0"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
