import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/custom_text.dart';
import 'bloc/profile_pic bloc.dart';
import 'gallery_camera_image.dart';

void showImagePickerDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "Choose Options",
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              const SizedBox(height: 10),
              const Divider(),

              // Pick from Gallery
              ListTile(
                leading: const Icon(Icons.photo),
                title: CustomText(
                  text: "Pick from Gallery",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                onTap: () async {
                  final file = await pickFromGallery();
                  if (file != null) {
                    print('Gallery picked image: $file');
                    context.read<ProfilePicCubit>().setImage(file);
                  }
                  context.pop();
                },
              ),

              const Divider(),

              // Take from Camera
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: CustomText(
                  text: "Take From Camera",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                onTap: () async {
                  final xfile = await openCameraFlow(context);
                  if (xfile != null) {
                    final file = File(xfile.path);
                    print('Camera picked image: $file');
                    context.read<ProfilePicCubit>().setImage(file);
                  }
                  context.pop();
                },
              ),

              const Divider(),

              // Remove Image Option (if image exists)
              BlocBuilder<ProfilePicCubit, ProfilePicState>(
                builder: (context, state) {
                  if (state.imageFile != null) {
                    return ListTile(
                      leading: const Icon(Icons.delete, color: Colors.red),
                      title: CustomText(
                        text: "Remove Image",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.red,
                      ),
                      onTap: () {
                        context.read<ProfilePicCubit>().removeImage();
                        context.pop();
                        Fluttertoast.showToast(msg: 'Image removed');
                      },
                    );
                  }
                  return const SizedBox();
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
