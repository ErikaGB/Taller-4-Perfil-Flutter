import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/perfil_page.dart';
import 'package:flutter_application_1/models/user_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<UserModel> users = [
    UserModel(
      name: "Karen",
      age: 16,
      category: "Menor de edad",
      image: "https://cdn-icons-png.flaticon.com/512/2922/2922561.png",
    ),
    UserModel(
      name: "Kenai",
      age: 20,
      category: "Mayor de edad",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRoL9FsL6tZCJGKO239RhGzdkdkOqrzkF3z8w&s",
    ),
    UserModel(
      name: "Erika",
      age: 28,
      category: "Mayor de edad",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQQDGUthjNbzyCJAO-D1JUFF6UFGmfVbPykTQ&s",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title), 
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            "Lista de Usuarios",
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(user.image), // 👈 foto
                        radius: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          user.name,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                      ElevatedButton(
                        child: const Text("Ver perfil"),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PerfilPage(user: user),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
