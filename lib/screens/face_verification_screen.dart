import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:permission_handler/permission_handler.dart';

import '../models/voter_model.dart';
import '../services/face_match_service.dart';
import '../services/storage_service.dart';
import 'dashboard_screen.dart';

class FaceVerificationScreen extends StatefulWidget {

  final String voterId;

  const FaceVerificationScreen({
    super.key,
    required this.voterId,
  });

  @override
  State<FaceVerificationScreen> createState() =>
      _FaceVerificationScreenState();
}

class _FaceVerificationScreenState
    extends State<FaceVerificationScreen> {

  CameraController? cameraController;

  bool isCameraInitialized = false;

  bool faceDetected = false;

  bool isProcessing = false;

  bool autoScanningStarted = false;

  String statusText =
      "SCANNING FACE...";

  File? registeredFace;

  @override
  void initState() {

    super.initState();

    loadRegisteredFace();

    initializeCamera();
  }

  void loadRegisteredFace() {

    List voters =
        StorageService.getAllVoters();

    for (var voter in voters) {

      final voterModel =
          VoterModel.fromMap(voter);

      if (voterModel.voterId ==
          widget.voterId) {

        if (voterModel
            .imagePath.isNotEmpty) {

          registeredFace = File(
            voterModel.imagePath,
          );
        }

        break;
      }
    }
  }

  Future<void> initializeCamera() async {

    await Permission.camera.request();

    final cameras =
        await availableCameras();

    final frontCamera =
        cameras.firstWhere(

      (camera) =>

          camera.lensDirection ==
          CameraLensDirection.front,
    );

    cameraController =
        CameraController(

      frontCamera,
      ResolutionPreset.medium,
    );

    await cameraController!
        .initialize();

    if (!mounted) return;

    setState(() {

      isCameraInitialized = true;
    });

    startAutoFaceScan();
  }

  void startAutoFaceScan() {

    if (autoScanningStarted) return;

    autoScanningStarted = true;

    Future.doWhile(() async {

      if (!mounted) return false;

      if (faceDetected) return false;

      await detectFace();

      await Future.delayed(
        const Duration(seconds: 2),
      );

      return true;
    });
  }

  Future<void> detectFace() async {

    if (cameraController == null) return;

    if (registeredFace == null) {

      setState(() {

        statusText =
            "NO REGISTERED FACE";
      });

      return;
    }

    if (isProcessing) return;

    isProcessing = true;

    try {

      final image =
          await cameraController!
              .takePicture();

      final inputImage =
          InputImage.fromFilePath(
        image.path,
      );

      final faceDetector =
          FaceDetector(

        options:
            FaceDetectorOptions(

          enableContours: true,

          enableClassification:
              true,

          enableTracking: true,
        ),
      );

      final faces =
          await faceDetector
              .processImage(
        inputImage,
      );

      if (faces.isEmpty) {

        if (!mounted) return;

        setState(() {

          faceDetected = false;

          statusText =
              "NO FACE DETECTED";
        });

        isProcessing = false;

        await faceDetector.close();

        return;
      }

      final face = faces.first;

      bool leftEyeOpen =

          (face.leftEyeOpenProbability ??
                  0) >
              0.5;

      bool rightEyeOpen =

          (face.rightEyeOpenProbability ??
                  0) >
              0.5;

      bool smiling =

          (face.smilingProbability ??
                  0) >
              0.4;

      bool isLiveFace =

          leftEyeOpen &&
          rightEyeOpen &&
          smiling;

      if (!isLiveFace) {

        if (!mounted) return;

        setState(() {

          faceDetected = false;

          statusText =
              "LIVENESS CHECK FAILED";
        });

        isProcessing = false;

        await faceDetector.close();

        return;
      }

      bool matched =
          await FaceMatchService
              .compareFaces(

        registeredImage:
            registeredFace!.path,

        loginImage:
            image.path,
      );

      if (!mounted) return;

      if (matched) {

        setState(() {

          faceDetected = true;

          statusText =
              "FACE MATCHED";
        });

        await Future.delayed(
          const Duration(seconds: 1),
        );

        if (!mounted) return;

        Navigator.pushReplacement(

          context,

          MaterialPageRoute(

            builder: (context) =>
                DashboardScreen(

              voterId:
                  widget.voterId,
            ),
          ),
        );

      } else {

        setState(() {

          faceDetected = false;

          statusText =
              "FACE DOES NOT MATCH";
        });
      }

      await faceDetector.close();

    } catch (e) {

      if (!mounted) return;

      setState(() {

        statusText =
            "FACE SCAN ERROR";
      });
    }

    isProcessing = false;
  }

  @override
  void dispose() {

    cameraController?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF081428),

      appBar: AppBar(

        title: const Text(
          "Face Verification",
        ),

        backgroundColor:
            Colors.deepPurple,
      ),

      body:
          isCameraInitialized == false

              ? const Center(
                  child:
                      CircularProgressIndicator(),
                )

              : Column(

                  children: [

                    if (registeredFace !=
                        null)

                      Padding(

                        padding:
                            const EdgeInsets.all(
                          15,
                        ),

                        child: Column(

                          children: [

                            const Text(

                              "REGISTERED FACE",

                              style: TextStyle(

                                color:
                                    Colors.white,

                                fontSize: 18,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                              height: 10,
                            ),

                            CircleAvatar(

                              radius: 50,

                              backgroundImage:
                                  FileImage(
                                registeredFace!,
                              ),
                            ),
                          ],
                        ),
                      ),

                    Expanded(

                      child: CameraPreview(
                        cameraController!,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Text(

                      statusText,

                      style: TextStyle(

                        color: faceDetected
                            ? Colors.greenAccent
                            : Colors.orangeAccent,

                        fontSize: 24,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 30,
                    ),

                    const Padding(

                      padding:
                          EdgeInsets.symmetric(
                        horizontal: 20,
                      ),

                      child: Text(

                        "Look at the camera and smile naturally",

                        textAlign:
                            TextAlign.center,

                        style: TextStyle(

                          color:
                              Colors.white70,

                          fontSize: 16,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 30,
                    ),
                  ],
                ),
    );
  }
}