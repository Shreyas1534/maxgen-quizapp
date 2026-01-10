import 'package:flutter/material.dart';
import '../../modules/profile_creation/controllers/profile_controller.dart';

class UploadIdModal extends StatelessWidget {
  final ProfileController controller;

  const UploadIdModal({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.cloud_upload, size: 60, color: Colors.blue),
          const SizedBox(height: 10),
          const Text(
            "Upload your ID here",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: controller.mockImageUpload,
            child: const Text("Browse"),
          )
        ],
      ),
    );
  }
}
