import 'dart:io';

import 'package:flutter/material.dart';

class ImagePickerButton extends StatelessWidget {
  final String? imagePath;
  final VoidCallback onPressed;

  const ImagePickerButton({super.key, this.imagePath, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (imagePath != null)
          Padding(
            padding: const EdgeInsets.all(8),
            child: Image.file(File(imagePath!), height: 100),
          ),
        ElevatedButton.icon(
          onPressed: onPressed,
          icon: const Icon(Icons.image),
          label: const Text("Adjuntar Imagen"),
        ),
      ],
    );
  }
}
