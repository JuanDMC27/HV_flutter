import 'package:flutter/material.dart';

class StudiesScreen extends StatelessWidget {
  const StudiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Simulando datos con List<Map>
    final List<Map<String, String>> estudios = List.generate(25, (index) {
      return {
        "nivel": index % 2 == 0 ? "Bachiller" : "Tecnólogo",
        "institucion": "Institución ${index + 1}",
        "año": "20${10 + index % 10}"
      };
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text("Estudios"),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: estudios.length,
        itemBuilder: (context, index) {
          final estudio = estudios[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: Colors.indigo.shade100,
                child: const Icon(Icons.school, color: Colors.indigo),
              ),
              title: Text(
                estudio["nivel"]!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    estudio["institucion"]!,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "Año: ${estudio["año"]}",
                    style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                  ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        "Seleccionaste ${estudio["nivel"]} en ${estudio["institucion"]}"),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
