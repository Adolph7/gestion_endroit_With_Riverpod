import 'package:flutter/material.dart';
import 'package:gestion_endroit/model/endroit.dart';
import 'package:gestion_endroit/vue/endroit_detail.dart'; 


class EndroitsList extends StatelessWidget {
  final List<Endroit> endroits;
  const EndroitsList({super.key, required this.endroits});

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return const Center(
        child: Text(
          "Pas d'endroits favoris pour le moment",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.black54,
            fontSize: 16,
            fontStyle: FontStyle.italic
          ),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 16),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: ListTile(
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => EndroitDetail(endroit: endroit)
                )
              );
            },
            title: Text(
              endroit.nom,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(45),
              child: Image.file(
                endroit.imageFichier,
                width: 60, 
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      }
    );
  }
}