import 'package:flutter/material.dart';
import 'package:gestion_endroit/model/endroit.dart'; 

class EndroitDetail extends StatelessWidget {
  final Endroit endroit;
  const EndroitDetail({super.key, required this.endroit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(endroit.nom),
      ),
      
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.file(
              endroit.imageFichier,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 260, 
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                return Container(
                  
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 7,
                        offset: const Offset(0, 3), 
                      ),
                    ],
                  ),
                  child: child,
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                endroit.nom,
                style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}