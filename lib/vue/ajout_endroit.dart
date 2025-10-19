import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestion_endroit/provider/endroits_utilisateurs.dart';
import 'dart:io';
import 'package:gestion_endroit/widgets/image_prise.dart'; 

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();
  File? _imagePrise; 

  void _enregistreEndroit() {
    final nomSaisi = _nomController.text.trim();

    if (nomSaisi.isEmpty || _imagePrise == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez saisir un nom et prendre une photo.')),
      );
      return; 
    }

    ref.read(endroitsprovider.notifier).ajoutEndroit(
      nom: nomSaisi,
      image: _imagePrise!, 
    );

    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajout d\'un nouveau endroit'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom de l\'endroit',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              ImagePrise(
                onPhotoSelectionne: (imageRecue) {
                  _imagePrise = imageRecue; 
                },
              ),

              const SizedBox(height: 16),

              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.white,
                ),
                onPressed: _enregistreEndroit, 
                icon: const Icon(Icons.add),
                label: const Text('Ajouter un nouvel endroit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
