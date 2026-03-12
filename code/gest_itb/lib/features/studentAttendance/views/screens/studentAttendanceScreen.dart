// vista de student atendence provisional 
import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/Usuario';

class StudentAtendenceView extends StatelessWidget {
  final Usuario usuario;

  const StudentAtendenceView({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // vuelve a la pantalla anterior
          },
        ),
      ),
      backgroundColor: Colors.white,
      body: const Center(
        child: Icon(
          Icons.person,
          size: 120,
          color: Colors.grey,
        ),
      ),
    );
  }
}