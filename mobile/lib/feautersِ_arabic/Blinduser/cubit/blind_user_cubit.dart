import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:camera/camera.dart';
import 'package:dio/dio.dart'; // Import Dio
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:naba/feauters%D9%90_arabic/Blinduser/screens/HomePage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../screens/MainBlindScreen.dart';

part 'blind_user_state.dart';

class BlindUserCubit extends Cubit<BlindUserState> {
  BlindUserCubit(this.navigatorKey) : super(BlindUserInitial()) {
    _dio = Dio();
  }

  static BlindUserCubit get(context) => BlocProvider.of(context);

  int selectedIndex = 2;
  final record = Record();
  final GlobalKey<NavigatorState> navigatorKey;
  bool isSpeakingCompleted = false;
  final FlutterTts flutterTts = FlutterTts();
  bool speechEnabled = false;
  bool isRecording = false;
  String _lastWords = '';
  SpeechToText speechToText = SpeechToText();
  CameraController? _cameraController;
  final AudioPlayer _audioPlayer = AudioPlayer();
  int currentIndex = 0;
  late Dio _dio;
  String? _audioPath;
  final String apikey = 'http://10.0.2.2:8000';
  String? _currentRecordingPath; // Store the current recording path

  List<Widget> screens = [BlindHomePage()];

  void onItemTapped(int index) {
    selectedIndex = index;
    emit(NavchangeBlind());
  }

  // // ---------------- CAMERA FUNCTIONS ----------------
  Future<void> initializeCamera() async {
    try {
      final cameras = await availableCameras();
      _cameraController = CameraController(
        cameras[0], // Use the first available camera
        ResolutionPreset.max, // Adjust resolution as needed
      );
      await _cameraController!.initialize();
      emit(CameraInitialized(_cameraController!));
    } catch (e) {
      emit(CameraError('Failed to initialize camera: $e'));
    }
  }

  Future<void> sendImageToBackend() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      emit(CameraError('Camera is not initialized'));
      return;
    }

    try {
      emit(SendingImage());
      final image = await _cameraController!.takePicture();
      final imageFile = File(image.path);
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(imageFile.path),
      });

      final response = await _dio.post(
        '$apikey/api/currency/image-recognition/',
        data: formData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final audioPath = responseData['audio_file_path'];
        if (audioPath != null) {
          emit(VoiceLoading());
          final path = '$apikey${audioPath}';
          await _audioPlayer.play(UrlSource(path));
        } else {
          emit(CameraError('No audio path received.'));
        }
      } else {
        emit(CameraError('Failed to upload image.'));
      }
    } catch (e) {
      emit(CameraError('Error sending image to backend: $e'));
    } finally {
      emit(CameraInitialized(_cameraController!));
    }
  }

  Future<void> PlaceRecognition() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      emit(CameraError('Camera is not initialized'));
      return;
    }

    try {
      emit(SendingImage());
      final image = await _cameraController!.takePicture();
      final imageFile = File(image.path);
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(imageFile.path),
      });

      final response = await _dio.post(
        '$apikey/api/image/caption/',
        data: formData,
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        final audioPath = responseData['audio_file'];
        if (audioPath != null) {
          emit(VoiceLoading());
          final path = '$apikey${audioPath}';
          await _audioPlayer.play(UrlSource(path));
        } else {
          emit(CameraError('No audio path received.'));
        }
      } else {
        emit(CameraError('Failed to upload image.'));
      }
    } catch (e) {
      emit(CameraError('Error sending image to backend: $e'));
    } finally {
      emit(CameraInitialized(_cameraController!));
    }
  }

  // // ---------------- SEND AUDIO RECORDING ----------------

  Future<void> sendRecordingToBackend(String filePath) async {
    try {
      // Create a Dio instance
      Dio dio = Dio();

      // Create a FormData object
      FormData formData = FormData.fromMap({
        'audio': await MultipartFile.fromFile(
          filePath,
          filename: 'audio_recording.m4a', // Optional: Set a filename
        ),
      });

      // Send the request
      Response response = await dio.post(
        '$apikey/api/vqa/process/', // Replace with your backend URL
        data: formData,
        options: Options(
          headers: {
            'Content-Type': 'multipart/form-data', // Set the content type
          },
        ),
      );

      // Check the response
      if (response.statusCode == 201) {
        final responseData = response.data;
        final audioPath = responseData['output_audio'];
        if (audioPath != null) {
          emit(VoiceLoading());
          final path = '$apikey${audioPath}';
          await _audioPlayer.play(UrlSource(path));
        } else {
          emit(CameraError('No audio path received.'));
        }
      } else {
        print('Failed to upload file: ${response.statusCode}');
      }
    } catch (e) {
      print('Error uploading file: $e');
    } finally {
      emit(CameraInitialized(_cameraController!));
    }
  }

  // // ---------------- AUDIO RECORDING ----------------
  Future<void> toggleRecording() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      emit(CameraError('Camera not initialized.'));
      return;
    }

    try {
      if (isRecording) {
        // Stop recording
        await record.stop();
        isRecording = false;
        emit(AudioRecording(false));

        // Restart the camera preview
        await _cameraController!.resumePreview();
        emit(CameraInitialized(_cameraController!));

        // Send the recording to the backend
        if (_currentRecordingPath != null) {
          await sendRecordingToBackend(_currentRecordingPath!);
        }
      } else {
        // Start recording
        await _cameraController!.pausePreview();

        Directory? directory = await getExternalStorageDirectory();
        if (directory == null) {
          emit(AudioError('Unable to access storage.'));
          return;
        }

        String downloadsPath = '${directory.path}/Download';
        await Directory(downloadsPath).create(recursive: true);

        String filePath = '$downloadsPath/audio_recording.m4a';

        if (await record.hasPermission()) {
          await record.start(
            path: filePath,
            encoder: AudioEncoder.aacLc,
            bitRate: 128000,
          );
          isRecording = true;
          _currentRecordingPath = filePath; // Save the current recording path
          emit(AudioRecording(true));
        } else {
          emit(AudioError('Microphone permission denied.'));
        }
      }
    } catch (e) {
      emit(AudioError('Error toggling recording: $e'));
    }
  }

  // ---------------- SPEECH RECOGNITION ----------------
  void speak(List<String> text) async {
    if (currentIndex < text.length && !isSpeakingCompleted) {
      await flutterTts.setLanguage("ar");
      await flutterTts.setPitch(1);
      await flutterTts.speak(text[currentIndex]);
    }
  }

  void speakNext(List<String> text) {
    if (currentIndex < text.length - 1) {
      currentIndex++;
      speak(text);
    }
  }

  void speakDoubleTap(List<String> text) {
    if (speechToText.isNotListening) {
      flutterTts.stop();
      startListening(text);
    } else {
      stopListening();
    }
  }

  void initSpeech() async {
    speechEnabled = await speechToText.initialize();
  }

  void startListening(List<String> text) async {
    await speechToText.listen(
      onResult: (result) => _onSpeechResult(result, text),
      localeId: 'ar',
    );
  }

  void _onSpeechResult(
      SpeechRecognitionResult result, List<String> text) async {
    _lastWords = result.recognizedWords;
    print(_lastWords);

    if (_lastWords.contains('العمله') || _lastWords == 'العرف على العمله') {
      sendImageToBackend();
    } else if (_lastWords.contains('المكان') ||
        _lastWords == 'العرف على المكان') {
      PlaceRecognition();
    } else if (_lastWords.contains('مساعده')) {
      navigatorKey.currentState?.pushReplacement(
        MaterialPageRoute(builder: (_) => MaibBlindScreen()),
      );
    }
  }

  void stopListening() async {
    await speechToText.stop();
  }

  // ---------------- CLEANUP ----------------
  @override
  Future<void> close() {
    _cameraController?.dispose();
    return super.close();
  }
}
