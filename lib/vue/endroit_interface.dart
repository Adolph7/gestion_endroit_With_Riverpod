import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestion_endroit/provider/endroits_utilisateurs.dart';
import 'package:gestion_endroit/widgets/endroit_list.dart'; 
import '../vue/ajout_endroit.dart'; 

class EndroitsInterface extends ConsumerWidget {
  const EndroitsInterface({super.key});

  void _ajouterNouvelEndroit(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => const AjoutEndroit(),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final endroitsUtilisateur = ref.watch(endroitsprovider); 
    
    final content = Padding(
      padding: const EdgeInsets.all(8.0),
      child: EndroitsList(endroits: endroitsUtilisateur),
    );
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes endroits préférés"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _ajouterNouvelEndroit(context);
            },
          ),
        ],
      ),
      body: content,
    );
  }
}


