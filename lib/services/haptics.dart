import 'package:flutter/services.dart';
import 'storage_service.dart';

abstract final class Haptics {
  static bool get _enabled => StorageService.getHapticEnabled();

  // Every call is guarded: devices without a vibrator / with haptics
  // disabled at OS level must never crash the game loop.
  static void light() {
    if (!_enabled) return;
    try {
      HapticFeedback.lightImpact();
    } catch (_) {}
  }

  static void medium() {
    if (!_enabled) return;
    try {
      HapticFeedback.mediumImpact();
    } catch (_) {}
  }

  static void heavy() {
    if (!_enabled) return;
    try {
      HapticFeedback.heavyImpact();
    } catch (_) {}
  }

  static void select() {
    if (!_enabled) return;
    try {
      HapticFeedback.selectionClick();
    } catch (_) {}
  }
}
