import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../camera/camera_view.dart';

Future<File?> pickFromGallery() async {
  final picker = ImagePicker();
  final picked = await picker.pickImage(source: ImageSource.gallery);

  if (picked != null) return File(picked.path);
  return null;
}

Future<File?> openCameraFlow(BuildContext context) async {
  final cameras = await availableCameras();
  final camera = cameras.first;

  final file = await Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => CameraScreen(cameras: cameras)),
  );

  return file;
}
