import 'package:flutter/material.dart';

class PersonalDataScreen extends StatelessWidget {
  const PersonalDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Datos Personales")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Nombres"),
              subtitle: const Text("Juan David"),
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text("Apellidos"),
              subtitle: const Text("Miranda Caicedo"),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Dirección"),
              subtitle: const Text("Calle 2 # 27 D 82"),
            ),
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text("Teléfono"),
              subtitle: const Text("305 882 1847"),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text("Email"),
              subtitle: const Text("juand_mirandac@gmail.com"),
            ),
          ],
        ),
      ),
    );
  }
}
