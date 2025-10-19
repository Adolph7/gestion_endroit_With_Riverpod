import 'dart:io';
import 'package:uuid/uuid.dart';


 const Uuid _uuid = Uuid();

class Endroit {
  final String id;
  final String nom;
  final File imageFichier;


  Endroit({required this.nom, required this.imageFichier, required String id}) : id = _uuid.v4();
}