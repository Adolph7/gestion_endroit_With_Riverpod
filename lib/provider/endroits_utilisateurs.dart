import 'dart:io';
import 'package:flutter_riverpod/legacy.dart';
import 'package:gestion_endroit/model/endroit.dart';
import 'package:uuid/uuid.dart';

final endroitsprovider = StateNotifierProvider<EndroitsUtilisateurs, List<Endroit>>((ref){
  return EndroitsUtilisateurs();
});

class EndroitsUtilisateurs extends StateNotifier<List<Endroit>> {
  final Uuid _uuid = const Uuid();

 EndroitsUtilisateurs() : super(const []);

 void ajoutEndroit ({
  required String nom, 
  required File image,
  }){
  final newEndroit = Endroit(
      id: _uuid.v4(),
      nom: nom,
      imageFichier: image,
    );

    state = [newEndroit, ...state];
 }
}