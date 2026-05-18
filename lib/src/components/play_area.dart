// Copyright 2023 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../brick_breaker.dart';

class PlayArea extends RectangleComponent with HasGameReference<BrickBreaker> {
  PlayArea() : super(children: [RectangleHitbox()]);

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();
    size = Vector2(game.width, game.height);
    // Se añade un degradado al fondo del juego
    paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xff4fc3f7), Color(0xffb3e5fc), Color(0xffe1f5fe)],
        stops: [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, game.width, game.height));

    // Se añaden las nubes al fondo del juego
    add(_CloudLayer());
  }
}

// Clase para dibujar un conjunto las nubes en el fondo del juego
class _CloudLayer extends PositionComponent {
  @override
  FutureOr<void> onLoad() async {
    super.onLoad();
    final clouds = [
      _Cloud(position: Vector2(80, 120), cloudScale: 1.0),
      _Cloud(position: Vector2(500, 80), cloudScale: 0.7),
      _Cloud(position: Vector2(650, 250), cloudScale: 1.2),
      _Cloud(position: Vector2(150, 380), cloudScale: 0.8),
      _Cloud(position: Vector2(580, 420), cloudScale: 0.9),
      _Cloud(position: Vector2(300, 600), cloudScale: 0.6),
      _Cloud(position: Vector2(680, 700), cloudScale: 1.1),
      _Cloud(position: Vector2(50, 850), cloudScale: 0.75),
      _Cloud(position: Vector2(500, 950), cloudScale: 1.0),
    ];

    await addAll(clouds);
  }
}

// Clase para dibujar las nubes en el fondo del juego
class _Cloud extends PositionComponent {
  _Cloud({required Vector2 position, required this.cloudScale})
    : super(position: position);

  final double cloudScale;

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.85);
    _drawCloud(canvas, paint, cloudScale);
  }

  void _drawCloud(Canvas canvas, Paint paint, double s) {
    canvas.drawCircle(Offset(0, 0), 40 * s, paint);
    canvas.drawCircle(Offset(50 * s, -10 * s), 55 * s, paint);
    canvas.drawCircle(Offset(110 * s, 0), 40 * s, paint);
    canvas.drawCircle(Offset(25 * s, 10 * s), 35 * s, paint);
    canvas.drawCircle(Offset(80 * s, 10 * s), 38 * s, paint);
    canvas.drawRect(Rect.fromLTWH(-10 * s, 0, 160 * s, 40 * s), paint);
  }
}
