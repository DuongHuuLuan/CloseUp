// lib/app/domain/models/sticker.dart
import 'dart:ui';

import 'package:flutter/material.dart';

class Sticker {
  final int id;
  final String emoji;
  Matrix4 matrix;

  Sticker({required this.id, required this.emoji, required this.matrix});
}
