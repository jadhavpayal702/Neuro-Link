<<<<<<< HEAD
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../services/navigation_service.dart';
import '../services/tts_service.dart';
=======
import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart' show ChangeNotifier, listEquals;
import 'package:flutter/widgets.dart' show ModalRoute;

import '../models/course_model.dart';
import '../services/command_service.dart';
import '../services/navigation_service.dart';
import '../services/tts_service.dart';
import '../services/voice_log.dart';
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
import '../services/voice_service.dart';
import 'neurobot_controller.dart';

enum VocalModeState {
  activeConversation,
  navigationMode,
  gameMode,
}

<<<<<<< HEAD
=======
enum VocalGameKind { none, quiz, memory, riddle }

>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
enum VocalSection {
  home,
  learn,
  communicate,
  play,
  control,
  community,
  navigation,
}

class VocalController extends ChangeNotifier {
  VocalController({
    required VoiceService voiceService,
    required TtsService ttsService,
    required NavigationService navigationService,
    required NeurobotController neurobotController,
<<<<<<< HEAD
  })  : _voiceService = voiceService,
        _ttsService = ttsService,
        _navigationService = navigationService,
        _neurobotController = neurobotController;
=======
    required VoiceNavigationService voiceNavigation,
  })  : _voiceService = voiceService,
        _ttsService = ttsService,
        _navigationService = navigationService,
        _neurobotController = neurobotController,
        _voiceNavigation = voiceNavigation;
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983

  final VoiceService _voiceService;
  final TtsService _ttsService;
  final NavigationService _navigationService;
  final NeurobotController _neurobotController;
<<<<<<< HEAD
=======
  final VoiceNavigationService _voiceNavigation;
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983

  VocalModeState _mode = VocalModeState.activeConversation;
  VocalSection _currentSection = VocalSection.home;
  String _lastHeard = '';
  String _statusMessage = 'Initializing voice system...';
  bool _initialized = false;
<<<<<<< HEAD
  void Function(VocalSection section, String? payload)? _navigationCallback;

  // Learning state
  final List<String> _courses = const <String>[
    'English speaking',
    'Computer skills',
    'Coding basics',
    'Daily life skills',
    'Interview skills',
    'Communication skills',
    'Financial literacy',
    'Orientation and mobility',
  ];
  int _currentLesson = 0;
  final Map<int, double> _lessonProgress = <int, double>{};

  // Game state
=======
  bool _neurobotAwake = false;
  Timer? _silenceTimer;

  VocalGameKind _gameKind = VocalGameKind.none;
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  int _memoryLevel = 1;
  List<int> _memorySequence = <int>[];
  int _quizScore = 0;
  int _quizIndex = 0;
<<<<<<< HEAD
  bool _neurobotAwake = false;
=======
  int _riddleIndex = 0;

  CourseModel? _activeCourse;
  int _lessonStepIndex = 0;

>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  static final RegExp _wakeWordPattern = RegExp(
    r'\b(?:hello|hey|hi)?\s*neuro\s*bot\b',
    caseSensitive: false,
  );
<<<<<<< HEAD
  final List<Map<String, Object>> _quizQuestions = const <Map<String, Object>>[
    <String, Object>{'q': 'What planet is known as the Red Planet?', 'a': <String>['mars']},
    <String, Object>{'q': 'How many days are there in a week?', 'a': <String>['7', 'seven']},
    <String, Object>{'q': 'What is two plus two?', 'a': <String>['4', 'four']},
=======

  final List<Map<String, Object>> _quizQuestions = <Map<String, Object>>[
    <String, Object>{
      'q': 'What planet is known as the Red Planet?',
      'a': <String>['mars'],
    },
    <String, Object>{
      'q': 'How many days are there in a week?',
      'a': <String>['7', 'seven'],
    },
    <String, Object>{
      'q': 'What is two plus two?',
      'a': <String>['4', 'four'],
    },
  ];

  final List<Map<String, Object>> _riddles = <Map<String, Object>>[
    <String, Object>{
      'q': 'What has keys but no locks, space but no room, and you can enter but not go inside?',
      'a': <String>['keyboard', 'a keyboard'],
    },
    <String, Object>{
      'q': 'What begins with T, ends with T, and has T in it?',
      'a': <String>['teapot', 'a teapot'],
    },
    <String, Object>{
      'q': 'I speak without a mouth and hear without ears. What am I?',
      'a': <String>['echo', 'an echo'],
    },
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  ];

  VocalModeState get mode => _mode;
  VocalSection get currentSection => _currentSection;
  String get lastHeard => _lastHeard;
  String get statusMessage => _statusMessage;
  bool get initialized => _initialized;
<<<<<<< HEAD
  int get currentLesson => _currentLesson;
  List<String> get courses => List<String>.unmodifiable(_courses);
=======
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  Map<int, double> get lessonProgress => Map<int, double>.unmodifiable(_lessonProgress);
  int get memoryLevel => _memoryLevel;
  List<int> get memorySequence => List<int>.unmodifiable(_memorySequence);
  int get quizScore => _quizScore;
  List<String> get chatHistory => _neurobotController.chatHistory;

<<<<<<< HEAD
  void attachNavigator(void Function(VocalSection section, String? payload) callback) {
    _navigationCallback = callback;
=======
  final Map<int, double> _lessonProgress = <int, double>{};

  List<String> get courses =>
      CourseModel.vocalCourses.map((c) => c.title).toList(growable: false);

  void _cancelSilenceTimer() {
    _silenceTimer?.cancel();
    _silenceTimer = null;
  }

  void _armSilencePrompt() {
    _cancelSilenceTimer();
    _silenceTimer = Timer(const Duration(seconds: 5), () async {
      VoiceLog.recovery('Silence timeout — prompting user');
      await _speakResponse(
        'You can say Learn, Communicate, Play, or Control.',
        restartListening: true,
      );
    });
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  String? _extractPromptAfterWakeWord(String speechText) {
    final text = speechText.trim();
    if (text.isEmpty) return null;
    final match = _wakeWordPattern.firstMatch(text);
    if (match == null) return null;
<<<<<<< HEAD
    final remainder = text.substring(match.end).replaceFirst(RegExp(r'^[,\s:.-]+'), '').trim();
=======
    final remainder = text
        .substring(match.end)
        .replaceFirst(RegExp(r'^[,\s:.-]+'), '')
        .trim();
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    return remainder;
  }

  Future<void> _activateNeurobotConversation({String initialPrompt = ''}) async {
    _mode = VocalModeState.activeConversation;
    _neurobotAwake = true;
<<<<<<< HEAD
    final shouldNavigate = _currentSection != VocalSection.communicate;
    _currentSection = VocalSection.communicate;
    if (shouldNavigate) {
      _navigationCallback?.call(VocalSection.communicate, null);
    }
    notifyListeners();

    if (initialPrompt.isEmpty) {
      await _speakResponse('NeuroBot is ready. Opening communication section. Please speak your message.');
      return;
    }

    await _speakResponse('Opening communication section.');
    final reply = await _neurobotController.replyToUser(initialPrompt);
    await _speakResponse(reply);
=======
    _currentSection = VocalSection.communicate;
    _voiceNavigation.pushCommunicate();
    notifyListeners();

    if (initialPrompt.isEmpty) {
      await _speakResponse(
        'Hello, how can I help you?',
        restartListening: true,
      );
      return;
    }

    await _speakResponse('Opening communication.', restartListening: false);
    final reply = await _neurobotController.replyToUser(initialPrompt);
    await _speakResponse(reply, restartListening: true);
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  Future<void> initializeVoiceMode() async {
    if (_initialized) return;
    await _ttsService.initialize();
    final ok = await _voiceService.initialize();
    final micPermissionGranted = await _voiceService.hasPermission;
    if (!ok || !micPermissionGranted) {
      _statusMessage =
          'Microphone permission is required. Please allow microphone access and reopen voice mode.';
      notifyListeners();
      await _ttsService.speak(_statusMessage);
<<<<<<< HEAD
=======
      VoiceLog.error('Mic init failed: ok=$ok permission=$micPermissionGranted');
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
      return;
    }
    _initialized = true;
    await _speakResponse(
<<<<<<< HEAD
      'Voice control is ready. Say NeuroBot to start conversation, or say Learn, Play, Communicate, Control, Community, Navigation, Back, or Help.',
      resumeListening: false,
    );
    await _voiceService.startConversationListening(_onVoiceText);
=======
      'Voice control is ready. Say Learn, Communicate, Play, Control, Community, Navigation, Back, Home, or Hello NeuroBot.',
      restartListening: false,
    );
    await _voiceService.startConversationListening(_onVoiceText);
    _armSilencePrompt();
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  Future<void> enterSection(VocalSection section) async {
    _currentSection = section;
    notifyListeners();
    await _announceSectionOptions(section, resumeListening: false);
  }

  Future<void> handleManualCommand(String command) async {
    final raw = command.toLowerCase().trim();
<<<<<<< HEAD
    await _onCommand(normalizeCommand(raw), rawInput: raw);
=======
    await _onCommand(CommandService.detectIntent(raw), rawInput: raw);
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  Future<void> emergencyAction() async {
    await _speakResponse(
      'Emergency mode activated. Alert sent and your current location has been prepared for sharing.',
    );
  }

  Future<void> repeatInstruction() async {
    await _announceSectionOptions(_currentSection);
  }

  Future<void> startLearning() async {
    _currentSection = VocalSection.learn;
<<<<<<< HEAD
    _navigationCallback?.call(VocalSection.learn, null);
    notifyListeners();
    await _speakResponse(
      'Learning module opened. Available courses are English speaking, Computer skills, Coding basics, and Daily life skills. Say the course name to begin.',
=======
    _voiceNavigation.pushLearn();
    notifyListeners();
    await _speakResponse(
      'Learning module opened. Say English Speaking, Basic Computer Skills, Daily Life Skills, or Coding Basics to begin a course.',
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    );
  }

  Future<void> selectCourseByVoice(String text) async {
    final lower = text.toLowerCase();
<<<<<<< HEAD
    final matchedIndex = _courses.indexWhere((c) => lower.contains(c.toLowerCase().split(' ').first));
    if (matchedIndex == -1) return;
    _currentLesson = matchedIndex;
    _lessonProgress[_currentLesson] = _lessonProgress[_currentLesson] ?? 0.0;
    notifyListeners();
    await _speakResponse(
      'Starting ${_courses[_currentLesson]}. Lesson is playing. Say continue to progress or back to return.',
=======
    final match = CourseModel.matchBySpeech(lower);
    if (match == null) {
      await _speakResponse(
        'Say one of: English Speaking, Basic Computer Skills, Daily Life Skills, or Coding Basics.',
      );
      return;
    }
    _activeCourse = match;
    _lessonStepIndex = 0;
    final idx = CourseModel.vocalCourses.indexOf(match);
    _lessonProgress[idx] = _lessonProgress[idx] ?? 0.0;
    notifyListeners();

    await _ttsService.speakWithPauses([
      'Welcome to ${match.title} course.',
      match.welcomeScript,
      match.lessonSteps.first,
    ]);
    await _speakResponse(
      'Do you want to continue to the next step, or say back to leave this course?',
      restartListening: true,
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    );
  }

  Future<void> continueLesson() async {
<<<<<<< HEAD
    final current = _lessonProgress[_currentLesson] ?? 0.0;
    final updated = (current + 0.25).clamp(0.0, 1.0);
    _lessonProgress[_currentLesson] = updated;
    notifyListeners();
    if (updated >= 1.0) {
      await _speakResponse(
        '${_courses[_currentLesson]} completed. Do you want to continue with another lesson or go back?',
      );
      return;
    }
    await _speakResponse(
      '${_courses[_currentLesson]} is now ${(updated * 100).round()} percent complete. Say continue or go back.',
    );
=======
    final course = _activeCourse;
    if (course == null) {
      await _speakResponse('Say a course name first.');
      return;
    }
    if (_lessonStepIndex >= course.lessonSteps.length - 1) {
      final idx = CourseModel.vocalCourses.indexOf(course);
      _lessonProgress[idx] = 1.0;
      notifyListeners();
      await _speakResponse(
        '${course.title} completed. Do you want to continue with another course or say back?',
      );
      return;
    }
    _lessonStepIndex++;
    final step = course.lessonSteps[_lessonStepIndex];
    final idx = CourseModel.vocalCourses.indexOf(course);
    final progress = (_lessonStepIndex + 1) / course.lessonSteps.length;
    _lessonProgress[idx] = progress;
    notifyListeners();
    await _speakResponse(step);
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  Future<void> startMemoryGame() async {
    _mode = VocalModeState.gameMode;
<<<<<<< HEAD
    final random = Random();
    _memorySequence = List<int>.generate(_memoryLevel + 2, (_) => random.nextInt(9) + 1);
    notifyListeners();
    await _speakResponse('Memory game started. Repeat this sequence: ${_memorySequence.join(', ')}');
  }

  Future<void> checkMemoryAnswer(String input) async {
=======
    _gameKind = VocalGameKind.memory;
    final random = Random();
    _memorySequence = List<int>.generate(_memoryLevel + 2, (_) => random.nextInt(9) + 1);
    notifyListeners();
    await _speakResponse(
      'Memory game. Listen to this sequence: ${_memorySequence.join(', ')}. Now repeat the numbers in order.',
    );
  }

  Future<void> checkMemoryAnswer(String input) async {
    if (_gameKind != VocalGameKind.memory) return;
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    final spoken = input
        .split(RegExp(r'[^0-9]+'))
        .where((s) => s.isNotEmpty)
        .map(int.parse)
        .toList();
    if (listEquals(spoken, _memorySequence)) {
      _memoryLevel++;
<<<<<<< HEAD
      await _speakResponse('Correct. Great job. Moving to level $_memoryLevel.');
      await startMemoryGame();
      return;
    }
    await _speakResponse('Try again. Say the sequence again or say back to exit game mode.');
=======
      await _speakResponse('Correct. Level $_memoryLevel.');
      await startMemoryGame();
      return;
    }
    await _speakResponse('Not quite. Say the sequence again, or say back to exit the game.');
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  Future<void> startQuizGame() async {
    _mode = VocalModeState.gameMode;
<<<<<<< HEAD
    _quizIndex = 0;
    notifyListeners();
    final firstQuestion = _quizQuestions[_quizIndex]['q'] as String;
    await _speakResponse('Quiz started. Question 1. $firstQuestion');
  }

  Future<void> submitQuizAnswer(String answer) async {
=======
    _gameKind = VocalGameKind.quiz;
    _quizIndex = 0;
    _quizScore = 0;
    notifyListeners();
    final firstQuestion = _quizQuestions[_quizIndex]['q'] as String;
    await _speakResponse('Quiz game. Question 1. $firstQuestion');
  }

  Future<void> submitQuizAnswer(String answer) async {
    if (_gameKind != VocalGameKind.quiz) return;
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    final answerText = answer.toLowerCase().trim();
    final expected = _quizQuestions[_quizIndex]['a'] as List<String>;
    final isCorrect = expected.any((token) => answerText.contains(token));
    if (isCorrect) {
      _quizScore += 10;
      notifyListeners();
      _quizIndex++;
      if (_quizIndex >= _quizQuestions.length) {
        _mode = VocalModeState.activeConversation;
<<<<<<< HEAD
        await _speakResponse('Correct. Quiz completed. Your final score is $_quizScore points.');
        return;
      }
      final nextQuestion = _quizQuestions[_quizIndex]['q'] as String;
      await _speakResponse('Correct. Next question ${_quizIndex + 1}. $nextQuestion');
      return;
    }
    await _speakResponse('That is not correct. Please try again.');
=======
        _gameKind = VocalGameKind.none;
        await _speakResponse('Quiz finished. Your score is $_quizScore points.');
        return;
      }
      final nextQuestion = _quizQuestions[_quizIndex]['q'] as String;
      await _speakResponse('Correct. Next question. $nextQuestion');
      return;
    }
    await _speakResponse('Incorrect. Try again.');
  }

  Future<void> startRiddleGame() async {
    _mode = VocalModeState.gameMode;
    _gameKind = VocalGameKind.riddle;
    _riddleIndex = 0;
    notifyListeners();
    final q = _riddles[_riddleIndex]['q'] as String;
    await _speakResponse('Riddle game. $q');
  }

  Future<void> submitRiddleAnswer(String answer) async {
    if (_gameKind != VocalGameKind.riddle) return;
    final lower = answer.toLowerCase().trim();
    final expected = _riddles[_riddleIndex]['a'] as List<String>;
    final ok = expected.any((e) => lower.contains(e));
    if (ok) {
      await _speakResponse('That is correct.');
      _riddleIndex++;
      if (_riddleIndex >= _riddles.length) {
        _mode = VocalModeState.activeConversation;
        _gameKind = VocalGameKind.none;
        await _speakResponse('You finished all riddles. Say play for more games.');
        return;
      }
      final q = _riddles[_riddleIndex]['q'] as String;
      await _speakResponse('Next riddle. $q');
      return;
    }
    await _speakResponse('Not yet. Guess again or say skip.');
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  Future<void> navigateToDestination(String destination) async {
    _mode = VocalModeState.navigationMode;
    _currentSection = VocalSection.navigation;
<<<<<<< HEAD
    _navigationCallback?.call(VocalSection.navigation, destination);
=======
    _voiceNavigation.pushNavigation();
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    notifyListeners();
    try {
      final steps = await _navigationService.buildVoiceGuidance(destinationLabel: destination);
      for (final step in steps) {
<<<<<<< HEAD
        await _speakResponse(step);
      }
      await _speakResponse('Say repeat to hear directions again, or stop navigation.');
    } catch (e) {
      await _speakResponse('Navigation failed: $e');
=======
        await _speakResponse(step, restartListening: false);
      }
      await _speakResponse('Say repeat to hear directions again, or stop navigation.');
    } catch (e) {
      VoiceLog.error('Navigation failed', error: e);
      await _speakResponse(
        'Navigation could not start. Check location permission. Say navigate again when ready.',
      );
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    }
  }

  Future<void> stopNavigation() async {
    if (_mode == VocalModeState.navigationMode) {
      _mode = VocalModeState.activeConversation;
      notifyListeners();
<<<<<<< HEAD
      await _speakResponse('Navigation stopped. You are back in conversation mode.');
    }
  }

  Future<void> _onVoiceText(String text, bool isFinal) async {
    _lastHeard = text;
    // ignore: avoid_print
    print('User said: $text');
    notifyListeners();
    if (!isFinal) return;
    final raw = text.toLowerCase().trim();
    final command = normalizeCommand(raw);
    // ignore: avoid_print
    print('Command detected: $command');
    await _onCommand(command, rawInput: raw);
  }

  String normalizeCommand(String input) {
    final original = input.toLowerCase();
    if (original.contains('stop navigation')) {
      return 'stop navigation';
    }
    if (original.contains('memory game')) {
      return 'memory game';
    }
    if (original.contains('quiz game')) {
      return 'quiz game';
    }
    if (original.contains('sound game')) {
      return 'sound game';
    }
    if (original.contains('turn on light')) {
      return 'turn on light';
    }
    if (original.contains('turn off fan')) {
      return 'turn off fan';
    }

    var text = input.toLowerCase().trim();
    text = text.replaceAll(RegExp(r'[^a-z0-9\s]'), ' ');
    text = text.replaceAll(
      RegExp(r'\b(navigate|navigation|go|to|open|please|section|module|screen|i|want|would|like|me|the|a)\b'),
      ' ',
    );
    text = text.replaceAll(RegExp(r'\s+'), ' ').trim();

    if (text.contains('learn') || text.contains('learning') || text.contains('course')) {
      return 'learn';
    }
    if (_wakeWordPattern.hasMatch(original)) {
      return 'wake neurobot';
    }
    if (text.contains('hello neurobot') || text.contains('hey neurobot') || text.contains('talk neurobot')) {
      return 'hello neurobot';
    }
    if (text.contains('communicate') || text.contains('communication') || text.contains('chat')) {
      return 'communicate';
    }
    if (text.contains('open games') || text.contains('start game') || text.contains('play') || text.contains('game')) {
      return 'play';
    }
    if (text.contains('control')) {
      return 'control';
    }
    if (text.contains('community')) {
      return 'community';
    }
    if (text.contains('help') || text.contains('option')) {
      return 'help';
    }
    if (text.contains('back')) {
      return 'back';
    }
    if (text.contains('repeat')) {
      return 'repeat';
    }
    if (text.contains('emergency')) {
      return 'emergency';
    }
    if (text.contains('navigation') || text.contains('navigate')) {
      return 'navigate';
    }
    if (text.contains('start chat') || text.contains('open chat')) {
      return 'communicate';
    }
    if (text.contains('continue')) {
      return 'continue';
    }
    if (original.contains('navigate') || original.contains('navigation') || original.contains('take me to')) {
      return 'navigate';
    }
    return text;
  }

  Future<void> _onCommand(String command, {String rawInput = ''}) async {
    if (command.isEmpty) return;

    if (command.contains('repeat')) {
=======
      await _speakResponse('Navigation stopped.');
    }
  }

  void _onVoiceText(String text, bool isFinal) {
    _lastHeard = text;
    VoiceLog.speech(isFinal ? 'final' : 'partial', detail: text);
    notifyListeners();
    if (!isFinal) return;
    _cancelSilenceTimer();
    unawaited(_processFinalSpeech(text));
  }

  Future<void> _processFinalSpeech(String text) async {
    final raw = text.toLowerCase().trim();
    final intent = CommandService.detectIntent(raw);
    VoiceLog.command('intent=$intent', detail: raw);
    await _onCommand(intent, rawInput: raw);
  }

  Future<void> _onCommand(String command, {String rawInput = ''}) async {
    if (command.isEmpty) {
      await _speakResponse('Sorry, I didn\'t understand. Please try again.');
      return;
    }

    if (command == CommandService.unrecognized) {
      if (_currentSection == VocalSection.learn && rawInput.isNotEmpty) {
        await selectCourseByVoice(rawInput);
        return;
      }
      if (_neurobotAwake || _currentSection == VocalSection.communicate) {
        try {
          final reply = await _neurobotController.replyToUser(rawInput.isEmpty ? command : rawInput);
          await _speakResponse(reply);
        } catch (e) {
          VoiceLog.error('NeuroBot failed', error: e);
          await _speakResponse(
            'I could not get a response. Check your connection and API key, then try again.',
          );
        }
        return;
      }
      await _speakResponse(
        'Sorry, I didn\'t understand. Please try again.',
      );
      return;
    }

    if (command == 'pause listening') {
      await _voiceService.pauseListening();
      await _ttsService.speak('Listening paused. Say resume listening when you want to continue.');
      return;
    }
    if (command == 'resume listening') {
      await _voiceService.resumeListening();
      await _speakResponse('Listening resumed.');
      return;
    }

    if (command == 'repeat') {
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
      final last = _ttsService.lastSpoken;
      if (last.isNotEmpty) {
        await _speakResponse(last);
      }
      return;
    }
<<<<<<< HEAD
=======

>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    final spokenText = rawInput.isEmpty ? command : rawInput;
    final wakePrompt = _extractPromptAfterWakeWord(spokenText);
    if (wakePrompt != null) {
      await _activateNeurobotConversation(initialPrompt: wakePrompt);
      return;
    }
<<<<<<< HEAD
    if (command.contains('hello neurobot')) {
      _neurobotAwake = true;
      await _speakResponse('Hello, I am NeuroBot. How can I assist you?');
      return;
    }
    if (command.contains('clear chat') || command.contains('clear conversation')) {
=======

    if (command == 'wake neurobot' || command.contains('hello neurobot')) {
      await _activateNeurobotConversation();
      return;
    }

    final courseFromSpeech = CourseModel.matchBySpeech(rawInput);
    final allowCourseByName = _currentSection == VocalSection.learn ||
        _currentSection == VocalSection.home;
    if (courseFromSpeech != null && allowCourseByName) {
      if (_currentSection != VocalSection.learn) {
        _currentSection = VocalSection.learn;
        _voiceNavigation.pushLearn();
        notifyListeners();
      }
      await selectCourseByVoice(rawInput);
      return;
    }

    if (command == 'clear chat') {
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
      _neurobotController.clearChat();
      await _speakResponse('Chat cleared.');
      return;
    }
<<<<<<< HEAD
    if (command.contains('help') || command == 'options') {
      await _announceSectionOptions(_currentSection);
      return;
    }
    if (command.contains('back')) {
      _mode = VocalModeState.activeConversation;
      _neurobotAwake = false;
      _currentSection = VocalSection.home;
      _navigationCallback?.call(VocalSection.home, null);
      notifyListeners();
      await _speakResponse('Going back to Vocal home. Say Learn, Communicate, Play, Navigate, or Control.');
      return;
    }
    if (command.contains('emergency')) {
      await emergencyAction();
      return;
    }
    if (command.contains('learn') || command.contains('course')) {
      await startLearning();
      return;
    }
    if (command.contains('communicate') || command.contains('chat')) {
      final shouldNavigate = _currentSection != VocalSection.communicate;
      _currentSection = VocalSection.communicate;
      if (shouldNavigate) {
        _navigationCallback?.call(VocalSection.communicate, null);
      }
      _neurobotAwake = true;
      notifyListeners();
      await _speakResponse('Opening communication module. NeuroBot is ready to listen.');
      return;
    }
    if (command.contains('play') || command.contains('game')) {
      _currentSection = VocalSection.play;
      _navigationCallback?.call(VocalSection.play, null);
      notifyListeners();
      await _speakResponse('Opening game module. Say memory game or quiz game to start.');
      return;
    }
    if (command.contains('memory game')) {
      await startMemoryGame();
      return;
    }
    if (command.contains('quiz game')) {
      await startQuizGame();
      return;
    }
    if (command.contains('sound game')) {
      _mode = VocalModeState.gameMode;
      notifyListeners();
      await _speakResponse('Sound recognition game. This is a bell sound. What do you think it is?');
      return;
    }
    if (command.contains('correct')) {
      await _speakResponse('Correct.');
      return;
    }
    if (command.contains('control')) {
      _currentSection = VocalSection.control;
      _navigationCallback?.call(VocalSection.control, null);
=======

    if (command == 'help') {
      await _announceSectionOptions(_currentSection);
      return;
    }

    if (command == 'emergency') {
      await emergencyAction();
      return;
    }

    if (command == 'home') {
      _navigateHomeVoice();
      await _speakResponse(
        'Returning home.',
      );
      return;
    }

    if (command == 'back') {
      _mode = VocalModeState.activeConversation;
      _neurobotAwake = false;
      _gameKind = VocalGameKind.none;
      _voiceNavigation.pop();
      _currentSection = VocalSection.home;
      notifyListeners();
      await _speakResponse('Going back.');
      return;
    }

    if (command == 'learn') {
      await startLearning();
      return;
    }

    if (command == 'communicate') {
      _currentSection = VocalSection.communicate;
      _neurobotAwake = true;
      _voiceNavigation.pushCommunicate();
      notifyListeners();
      await _speakResponse('Opening communication. NeuroBot is ready.');
      return;
    }

    if (command == 'play') {
      _currentSection = VocalSection.play;
      _voiceNavigation.pushPlay();
      notifyListeners();
      await _speakResponse('Opening games. Say quiz game, memory game, or riddle game.');
      return;
    }

    if (command == 'memory game') {
      await startMemoryGame();
      return;
    }
    if (command == 'quiz game') {
      await startQuizGame();
      return;
    }
    if (command == 'riddle game') {
      await startRiddleGame();
      return;
    }

    if (command == 'control') {
      _currentSection = VocalSection.control;
      _voiceNavigation.pushControl();
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
      notifyListeners();
      await _speakResponse('Opening control module.');
      return;
    }
<<<<<<< HEAD
    if (command.contains('turn on light')) {
      await _speakResponse('Light turned on.');
      return;
    }
    if (command.contains('turn off fan')) {
      await _speakResponse('Fan turned off.');
      return;
    }
    if (command.contains('community')) {
      _currentSection = VocalSection.community;
      _navigationCallback?.call(VocalSection.community, null);
=======

    if (command == 'community') {
      _currentSection = VocalSection.community;
      _voiceNavigation.pushCommunity();
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
      notifyListeners();
      await _speakResponse('Opening community module.');
      return;
    }
<<<<<<< HEAD
    if (command.contains('navigate') || rawInput.contains('take me to')) {
=======

    if (command == 'navigate') {
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
      final destination = _extractDestination(rawInput.isEmpty ? command : rawInput);
      await navigateToDestination(destination);
      return;
    }
<<<<<<< HEAD
    if (command.contains('stop navigation')) {
      await stopNavigation();
      return;
    }
    if (command.contains('continue')) {
      await continueLesson();
      return;
    }
    if (_mode == VocalModeState.gameMode && command.contains(RegExp(r'\d'))) {
      await checkMemoryAnswer(command);
      return;
    }
    if (_mode == VocalModeState.gameMode) {
      await submitQuizAnswer(command);
      return;
    }
    if (_currentSection == VocalSection.learn) {
      await selectCourseByVoice(command);
=======

    if (command == 'stop navigation') {
      await stopNavigation();
      return;
    }

    if (command == 'continue' || command == 'yes') {
      if (_activeCourse != null && _currentSection == VocalSection.learn) {
        await continueLesson();
        return;
      }
    }

    if (command == 'no' && _activeCourse != null) {
      await _speakResponse('Okay. Say back or choose another course.');
      return;
    }

    if (_mode == VocalModeState.gameMode) {
      if (_gameKind == VocalGameKind.memory) {
        await checkMemoryAnswer(command);
        return;
      }
      if (_gameKind == VocalGameKind.quiz) {
        await submitQuizAnswer(command);
        return;
      }
      if (_gameKind == VocalGameKind.riddle) {
        await submitRiddleAnswer(command);
        return;
      }
    }

    if (_currentSection == VocalSection.learn) {
      await selectCourseByVoice(rawInput.isEmpty ? command : rawInput);
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
      return;
    }

    if (_neurobotAwake || _currentSection == VocalSection.communicate) {
      final prompt = rawInput.isEmpty ? command : rawInput;
<<<<<<< HEAD
      final reply = await _neurobotController.replyToUser(prompt);
      await _speakResponse(reply);
      return;
    }

    await _speakResponse('Sorry, I did not understand. Please say Learn, Play, Communicate, or Help.');
  }

  String _extractDestination(String command) {
    const prefixes = <String>[
      'navigate to',
      'take me to',
      'navigate',
    ];
    for (final prefix in prefixes) {
      if (command.startsWith(prefix)) {
        final text = command.replaceFirst(prefix, '').trim();
=======
      try {
        final reply = await _neurobotController.replyToUser(prompt);
        await _speakResponse(reply);
      } catch (e) {
        VoiceLog.error('NeuroBot failed', error: e);
        await _speakResponse(
          'I could not get a response. Check your connection and API key, then try again.',
        );
      }
      return;
    }

    await _speakResponse(
      'Sorry, I didn\'t understand. Say Learn, Communicate, Play, Control, or Help.',
    );
  }

  void _navigateHomeVoice() {
    final nav = _voiceNavigation.navigatorKey.currentState;
    final ctx = _voiceNavigation.navigatorKey.currentContext;
    if (nav == null || ctx == null) return;
    final name = ModalRoute.of(ctx)?.settings.name;
    if (name != null &&
        name != VoiceNavigationService.vocalHome &&
        name.startsWith('/vocal/')) {
      _voiceNavigation.popToVocalHome();
      return;
    }
    if (name == VoiceNavigationService.vocalHome) {
      _voiceNavigation.popToAppRoot();
      return;
    }
    _voiceNavigation.popToAppRoot();
  }

  String _extractDestination(String command) {
    const prefixes = <String>['navigate to', 'take me to', 'navigate', 'go to'];
    var lower = command.toLowerCase();
    for (final prefix in prefixes) {
      if (lower.contains(prefix)) {
        final idx = lower.indexOf(prefix);
        final text = command.substring(idx + prefix.length).trim();
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
        if (text.isNotEmpty) return text;
      }
    }
    return 'nearby destination';
  }

  Future<void> _announceSectionOptions(VocalSection section, {bool resumeListening = true}) async {
    final message = switch (section) {
      VocalSection.home =>
<<<<<<< HEAD
        'Available commands are Learn, Communicate, Play, Navigate, Control, Community, Help, and Emergency.',
      VocalSection.learn =>
        'You are in Learn. Say English speaking, Computer skills, Coding basics, Daily life skills, Interview skills, Communication skills, Financial literacy, or Orientation and mobility.',
      VocalSection.communicate =>
        'You are in Communicate. Say NeuroBot and then speak naturally. You can say repeat to hear my last response, or clear chat.',
      VocalSection.play =>
        'You are in Play. Say memory game to repeat number sequences, or quiz game for spoken questions.',
      VocalSection.control =>
        'You are in Control. Say turn on light, turn off fan, or back.',
      VocalSection.community =>
        'You are in Community. Say create room, join room, or back.',
      VocalSection.navigation =>
        'You are in Navigation mode. Say repeat to hear guidance again, or stop navigation.',
    };
    await _speakResponse(message, resumeListening: resumeListening);
  }

  Future<void> _speakResponse(String text, {bool resumeListening = true}) async {
    _statusMessage = text;
    notifyListeners();
    if (resumeListening) {
      await _voiceService.stopListening();
    }
    await _ttsService.speak(text);
    if (resumeListening) {
      await _voiceService.restartContinuousListening(_onVoiceText);
    }
=======
        'Available commands are Learn, Communicate, Play, Navigate, Control, Community, Help, Home, Back, and Emergency.',
      VocalSection.learn =>
        'You are in Learn. Say English Speaking, Basic Computer Skills, Daily Life Skills, or Coding Basics. Say continue for the next step.',
      VocalSection.communicate =>
        'You are in Communicate. Say Hello NeuroBot, then speak naturally. Say clear chat or repeat.',
      VocalSection.play =>
        'You are in Play. Say quiz game, memory game, or riddle game.',
      VocalSection.control =>
        'You are in Control. Say turn on light, turn off fan, or back.',
      VocalSection.community =>
        'You are in Community. Say back to return.',
      VocalSection.navigation =>
        'Navigation mode. Say stop navigation or repeat.',
    };
    await _speakResponse(message, restartListening: resumeListening);
  }

  Future<void> _speakResponse(String text, {bool restartListening = true}) async {
    _statusMessage = text;
    notifyListeners();
    if (restartListening) {
      await _voiceService.stopListening();
    }
    await _ttsService.speak(text);
    if (restartListening) {
      await _voiceService.restartContinuousListening(_onVoiceText);
    }
    _armSilencePrompt();
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
  }

  @override
  void dispose() {
<<<<<<< HEAD
=======
    _cancelSilenceTimer();
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
    _voiceService.stopListening();
    _ttsService.stop();
    super.dispose();
  }
}
