part of 'blind_user_cubit.dart';

@immutable
abstract class BlindUserState {}

class BlindUserInitial extends BlindUserState {}

class NavchangeBlind extends BlindUserState {}

class CameraLoading extends BlindUserState {}

class VoiceLoading extends BlindUserState {}

class CameraInitialized extends BlindUserState {
  final CameraController cameraController;

  CameraInitialized(this.cameraController);
}

class CameraError extends BlindUserState {
  final String error;

  CameraError(this.error);
}

class SendingImage extends BlindUserState {}

class AudioRecording extends BlindUserState {
  final bool isrecorde;
  AudioRecording(this.isrecorde);
}

class AudioError extends BlindUserState {
  final String error;

  AudioError(this.error);
}

class AudioUploaded extends BlindUserState {}

class AudioReceived extends BlindUserState {
  final String audioPath;
  AudioReceived(this.audioPath);
}
