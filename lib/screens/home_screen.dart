import 'package:flutter/material.dart';
import 'package:hv_juan/screens/about_screen.dart';
import 'package:hv_juan/screens/data_screen.dart';
import 'studies_screen.dart';
// Aquí después puedes importar también empleos_screen.dart

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menú HV")),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
              child: Text(
                "Panel de Usuario",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Inicio"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("Acerca de"),
              onTap: () {
                Navigator.push(
                context, MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.mail),
              title: const Text("Correo"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Salir"),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person, color: Colors.blue),
            title: const Text("Datos Personales"),
            subtitle: const Text("Información básica de usuario"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const PersonalDataScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.school, color: Colors.green),
            title: const Text("Estudios"),
            subtitle: const Text("Información académica"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const StudiesScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.work, color: Colors.orange),
            title: const Text("Empleos"),
            subtitle: const Text("Experiencia laboral"),
            onTap: () {
              
            },
          ),
        ],
      ),
    );
  }
}
