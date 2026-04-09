import 'dart:async';

import 'package:speech_to_text/speech_to_text.dart';
import 'package:speech_to_text/speech_recognition_result.dart';

<<<<<<< HEAD
typedef VoiceTextCallback = void Function(String text, bool isFinal);

class VoiceService {
  final SpeechToText _speech = SpeechToText();
  VoiceTextCallback? _onText;
  bool _continuous = false;
  bool _active = false;
  bool _initialized = false;

  bool get isListening => _speech.isListening;
  bool get isInitialized => _initialized;
=======
import 'voice_log.dart';

typedef VoiceTextCallback = void Function(String text, bool isFinal);

/// Single-listener speech service with guarded restarts (no stacked sessions).
class VoiceService {
  VoiceService();

  final SpeechToText _speech = SpeechToText();
  VoiceTextCallback? _onText;
  bool _continuous = true;
  bool _active = true;
  bool _paused = false;
  bool _initialized = false;
  bool _listenCycleInFlight = false;
  Timer? _restartDebounce;
  static const _restartDebounceMs = 320;

  bool get isListening => _speech.isListening;
  bool get isInitialized => _initialized;
  bool get isPaused => _paused;
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  Future<bool> get hasPermission => _speech.hasPermission;

  Future<bool> initialize() async {
    _initialized = await _speech.initialize(
      onStatus: _handleStatus,
<<<<<<< HEAD
      onError: (_) {},
    );
    return _initialized;
  }

  Future<void> startPassiveListening(VoiceTextCallback onText) async {
    _onText = onText;
    _continuous = true;
    _active = true;
    await _listen();
=======
      onError: _handleError,
    );
    VoiceLog.listener('initialize done=$_initialized', detail: null);
    return _initialized;
  }

  /// Pause: stop engine; no restarts until [resumeListening].
  Future<void> pauseListening() async {
    _paused = true;
    _restartDebounce?.cancel();
    await _stopListenSafe();
    VoiceLog.listener('paused', detail: null);
  }

  Future<void> resumeListening() async {
    _paused = false;
    _active = true;
    _continuous = true;
    await _scheduleListen(reason: 'resume');
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  Future<void> startConversationListening(VoiceTextCallback onText) async {
    _onText = onText;
    _continuous = true;
    _active = true;
<<<<<<< HEAD
    await _listen();
=======
    _paused = false;
    await _scheduleListen(reason: 'start');
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  Future<void> restartContinuousListening(VoiceTextCallback onText) async {
    _onText = onText;
    _continuous = true;
    _active = true;
<<<<<<< HEAD
    if (_speech.isListening) {
      await _speech.stop();
    }
    await _listen();
=======
    await _scheduleListen(reason: 'restart_after_tts');
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  Future<void> stopListening() async {
    _active = false;
    _continuous = false;
<<<<<<< HEAD
=======
    _restartDebounce?.cancel();
    await _stopListenSafe();
    VoiceLog.listener('stopListening', detail: null);
  }

  Future<void> _stopListenSafe() async {
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    if (_speech.isListening) {
      await _speech.stop();
    }
  }

<<<<<<< HEAD
  Future<void> _listen() async {
    if (!_initialized || _speech.isListening || !_active) return;
    await _speech.listen(
      onResult: _handleResult,
      listenFor: const Duration(minutes: 2),
      pauseFor: const Duration(seconds: 2),
      listenOptions: SpeechListenOptions(
        partialResults: true,
        cancelOnError: false,
        listenMode: ListenMode.dictation,
      ),
    );
=======
  Future<void> _scheduleListen({required String reason}) async {
    if (!_initialized || _paused || !_active) return;
    _restartDebounce?.cancel();
    _restartDebounce = Timer(const Duration(milliseconds: _restartDebounceMs), () {
      unawaited(_startListenCycle(reason: reason));
    });
  }

  Future<void> _startListenCycle({required String reason}) async {
    if (!_initialized || _paused || !_active) return;
    if (_listenCycleInFlight) {
      VoiceLog.listener('skip duplicate listen cycle', detail: reason);
      return;
    }
    if (_speech.isListening) {
      VoiceLog.listener('already listening', detail: reason);
      return;
    }
    _listenCycleInFlight = true;
    try {
      VoiceLog.listener('listen start', detail: reason);
      await _speech.listen(
        onResult: _handleResult,
        listenFor: const Duration(minutes: 30),
        pauseFor: const Duration(seconds: 3),
        listenOptions: SpeechListenOptions(
          partialResults: true,
          cancelOnError: false,
          listenMode: ListenMode.dictation,
        ),
      );
    } catch (e, st) {
      VoiceLog.error('listen failed', error: e, stack: st);
      VoiceLog.recovery('Scheduling listen retry after error');
      if (_active && !_paused) {
        await _scheduleListen(reason: 'recover_after_error');
      }
    } finally {
      _listenCycleInFlight = false;
    }
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  void _handleResult(SpeechRecognitionResult result) {
    final text = result.recognizedWords.trim();
    if (text.isEmpty) return;
<<<<<<< HEAD
=======
    VoiceLog.speech(
      result.finalResult ? 'FINAL' : 'partial',
      detail: text,
    );
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    _onText?.call(text, result.finalResult);
  }

  void _handleStatus(String status) {
<<<<<<< HEAD
    final shouldRestart =
        _active && _continuous && (status == 'done' || status == 'notListening');
    if (shouldRestart) {
      Future<void>.delayed(const Duration(milliseconds: 250), _listen);
=======
    VoiceLog.listener('status=$status', detail: 'continuous=$_continuous active=$_active paused=$_paused');
    final shouldRestart = _active &&
        !_paused &&
        _continuous &&
        (status == 'done' || status == 'notListening');
    if (shouldRestart) {
      unawaited(_scheduleListen(reason: 'status_$status'));
    }
  }

  void _handleError(dynamic error) {
    VoiceLog.error('speech error', error: error);
    VoiceLog.recovery('Restarting listener after speech error');
    if (_active && !_paused) {
      unawaited(_scheduleListen(reason: 'onError'));
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    }
  }
}
