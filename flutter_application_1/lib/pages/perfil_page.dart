import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/user_model.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key, required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(user.image),
            ),
            const SizedBox(height: 20),
            Text("Nombre: ${user.name}"),
            Text("Edad: ${user.age}"),
            Text("Categoría: ${user.category}"),
          ],
        ),
      ),
    );
  }
}
