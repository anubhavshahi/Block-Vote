import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../models/voter_model.dart';
import '../services/storage_service.dart';

class RegisterVoterScreen extends StatefulWidget {

  const RegisterVoterScreen({
    super.key,
  });

  @override
  State<RegisterVoterScreen> createState() =>
      _RegisterVoterScreenState();
}

class _RegisterVoterScreenState
    extends State<RegisterVoterScreen> {

  final TextEditingController
      nameController =
          TextEditingController();

  final TextEditingController
      voterIdController =
          TextEditingController();

  final TextEditingController
      aadhaarController =
          TextEditingController();

  final TextEditingController
      addressController =
          TextEditingController();

  File? voterImage;

  Future<void> captureFace() async {

    final cameras =
        await availableCameras();

    final frontCamera =
        cameras.firstWhere(

      (camera) =>

          camera.lensDirection ==
          CameraLensDirection.front,
    );

    final CameraController
        cameraController =
            CameraController(

      frontCamera,
      ResolutionPreset.medium,
    );

    await cameraController.initialize();

    final image =
        await cameraController
            .takePicture();

    final directory =
        await getApplicationDocumentsDirectory();

    final imagePath = p.join(

      directory.path,

      "${voterIdController.text}.png",
    );

    final savedImage =
        await File(image.path).copy(
      imagePath,
    );

    voterImage = savedImage;

    await cameraController.dispose();

    if (!mounted) return;

    setState(() {});
  }

  Future<void> registerVoter() async {

    if (nameController.text.isEmpty ||
        voterIdController.text.isEmpty ||
        aadhaarController.text.isEmpty ||
        addressController.text.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "Please fill all fields",
          ),
        ),
      );

      return;
    }

    if (aadhaarController.text.length <
        12) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "Invalid Aadhaar Number",
          ),
        ),
      );

      return;
    }

    if (voterImage == null) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "Please capture voter face",
          ),
        ),
      );

      return;
    }

    VoterModel voter = VoterModel(

      name: nameController.text,

      voterId:
          voterIdController.text,

      aadhaar:
          aadhaarController.text,

      address:
          addressController.text,

      imagePath:
          voterImage!.path,
    );

    bool success =
        await StorageService
            .saveVoter(voter);

    if (!mounted) return;

    if (!success) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          backgroundColor:
              Colors.red,

          content: Text(

            "Duplicate Voter ID or Aadhaar Found",
          ),
        ),
      );

      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(

        backgroundColor:
            Colors.green,

        content: Text(
          "Voter Registered Successfully",
        ),
      ),
    );

    nameController.clear();
    voterIdController.clear();
    aadhaarController.clear();
    addressController.clear();

    setState(() {

      voterImage = null;
    });
  }

  Widget buildTextField({

    required TextEditingController
        controller,

    required String hint,

  }) {

    return Padding(

      padding: const EdgeInsets.only(
        bottom: 20,
      ),

      child: TextField(

        controller: controller,

        style: const TextStyle(
          color: Colors.white,
        ),

        decoration: InputDecoration(

          hintText: hint,

          hintStyle:
              const TextStyle(
            color: Colors.white70,
          ),

          filled: true,

          fillColor: Colors.white10,

          border: OutlineInputBorder(

            borderRadius:
                BorderRadius.circular(
              20,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF081428),

      appBar: AppBar(

        title: const Text(
          "Register Voter",
        ),

        backgroundColor:
            Colors.deepPurple,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(
          20,
        ),

        child: Column(

          children: [

            const SizedBox(
              height: 20,
            ),

            GestureDetector(

              onTap: captureFace,

              child: Container(

                height: 160,
                width: 160,

                decoration: BoxDecoration(

                  color: Colors.white10,

                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),

                  image: voterImage != null

                      ? DecorationImage(

                          image: FileImage(
                            voterImage!,
                          ),

                          fit: BoxFit.cover,
                        )

                      : null,
                ),

                child: voterImage == null

                    ? const Icon(

                        Icons.camera_alt,

                        size: 80,

                        color:
                            Colors.white70,
                      )

                    : null,
              ),
            ),

            const SizedBox(height: 15),

            const Text(

              "Tap to Capture Face",

              style: TextStyle(
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 30),

            buildTextField(
              controller: nameController,
              hint: "Enter Voter Name",
            ),

            buildTextField(
              controller: voterIdController,
              hint: "Enter Voter ID",
            ),

            buildTextField(
              controller: aadhaarController,
              hint: "Enter Aadhaar Number",
            ),

            buildTextField(
              controller: addressController,
              hint: "Enter Address",
            ),

            const SizedBox(height: 20),

            SizedBox(

              width: double.infinity,
              height: 60,

              child: ElevatedButton(

                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.deepPurple,
                ),

                onPressed:
                    registerVoter,

                child: const Text(

                  "REGISTER VOTER",

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}