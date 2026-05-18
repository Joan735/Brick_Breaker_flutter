// Copyright 2023 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class OverlayScreen extends StatelessWidget {
  const OverlayScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
    required this.emoji,
  });

  // Nuevas variables backgroundColor y emoji 
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final String emoji;

  @override
  Widget build(BuildContext context) {
    return Container(
      // Se ha añadido el color de fondo
      color: backgroundColor,
      alignment: const Alignment(0, -0.15),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Añade un emoji con animacion
          Text(emoji, style: const TextStyle(fontSize: 64)).animate().scale(
            duration: 500.ms,
            curve: Curves.elasticOut,
            begin: const Offset(0.3, 0.3),
            end: const Offset(1.0, 1.0),
          ),
          // Espacio entre el emoji y el título
          const SizedBox(height: 16),
          // Titulo de color blanco y tamaño 36
          Text(
            title,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              color: Colors.white,
              fontSize: 36,
            ),
          ).animate().slideY(duration: 750.ms, begin: -3, end: 0),
          // Espacio entre el título y el subtítulo
          const SizedBox(height: 24),
          // Subtítulo de color blanco gris y tamaño 18
          Text(
                subtitle,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white70,
                  fontSize: 18,
                ),
              )
              .animate(onPlay: (controller) => controller.repeat())
              .fadeIn(duration: 1.seconds)
              .then()
              .fadeOut(duration: 1.seconds),
        ],
      ),
    );
  }
}
