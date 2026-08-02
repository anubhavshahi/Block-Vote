
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class FaceMatchService {

  static Future<bool> compareFaces({

    required String registeredImage,

    required String loginImage,

  }) async {

    final detector =
        FaceDetector(

      options:
          FaceDetectorOptions(

        enableContours: true,

        enableClassification: true,

        enableTracking: true,
      ),
    );

    final registeredInput =
        InputImage.fromFilePath(
      registeredImage,
    );

    final loginInput =
        InputImage.fromFilePath(
      loginImage,
    );

    final registeredFaces =
        await detector.processImage(
      registeredInput,
    );

    final loginFaces =
        await detector.processImage(
      loginInput,
    );

    await detector.close();

    if (registeredFaces.isEmpty ||
        loginFaces.isEmpty) {

      return false;
    }

    final registeredFace =
        registeredFaces.first;

    final loginFace =
        loginFaces.first;

    double registeredWidth =
        registeredFace.boundingBox.width;

    double loginWidth =
        loginFace.boundingBox.width;

    double difference =
        (registeredWidth - loginWidth)
            .abs();

    return difference < 40;
  }
}