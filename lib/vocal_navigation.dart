import 'package:flutter/material.dart';

<<<<<<< HEAD
import 'screens/communicate_screen.dart';
import 'screens/community_screen.dart';
import 'screens/control_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/play_screen.dart';

/// Pushes the Vocal Mode section that matches [index] (0–4).
void pushVocalSection(BuildContext context, int index) {
  final Widget page = switch (index) {
    0 => const LearnScreen(),
    1 => const CommunicateScreen(),
    2 => const PlayScreen(),
    3 => const ControlScreen(),
    4 => const CommunityScreen(),
    _ => const LearnScreen(),
  };
  Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
=======
import 'services/navigation_service.dart';

/// Pushes the Vocal Mode section that matches [index] (0–4) using named routes.
void pushVocalSection(BuildContext context, int index) {
  final String route = switch (index) {
    0 => VoiceNavigationService.learn,
    1 => VoiceNavigationService.communicate,
    2 => VoiceNavigationService.play,
    3 => VoiceNavigationService.control,
    4 => VoiceNavigationService.community,
    _ => VoiceNavigationService.learn,
  };
  Navigator.of(context).pushNamed(route);
>>>>>>> 413e725c7eb92dea5a0cd8f9fdcb5285b83eb983
}
