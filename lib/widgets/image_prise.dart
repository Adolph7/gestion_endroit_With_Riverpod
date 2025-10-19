import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {

  final void Function(File image) onPhotoSelectionne;

  const ImagePrise({
    super.key,
    required this.onPhotoSelectionne,
  });

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionne;

  Future<void> _prendrePhoto() async {
    final imagePicker = ImagePicker();

    final photoPrise = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (photoPrise == null) {
      return;
    }

    final imageFichier = File(photoPrise.path);

    setState(() {
      _photoSelectionne = imageFichier;
    });

    widget.onPhotoSelectionne(_photoSelectionne!);
  }

  @override
  Widget build(BuildContext context) {
    Widget content = TextButton.icon(
      icon: const Icon(Icons.camera),
      label: Text(
        'Prendre photo',
        style: TextStyle(
          color: Theme.of(context).primaryColor,
        ),
      ),
      onPressed: _prendrePhoto,
    );

    if (_photoSelectionne != null) {
      content = GestureDetector(
        onTap: _prendrePhoto, 
        child: Image.file(
          _photoSelectionne!,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
      );
    }

    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: content,
    );
  }
}