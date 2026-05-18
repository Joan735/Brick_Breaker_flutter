// Copyright 2023 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';

import '../config.dart';

// Se añade la variable de vidas para mostrarla en el ScoreCard
class ScoreCard extends StatelessWidget {
  const ScoreCard({super.key, required this.score, required this.lives});

  final ValueNotifier<int> score;
  final ValueNotifier<int> lives;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 18),
      // Row para mostrar score y vidas en la misma línea
      child: SizedBox(
        width: gameWidth/2.5,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Muestra el score del jugador
            ValueListenableBuilder<int>(
              valueListenable: score,
              builder: (context, score, child) {
                return Text(
                  'Score: $score'.toUpperCase(),
                  style: Theme.of(context).textTheme.titleLarge!,
                );
              },
            ),
            // Muestra los corazones según las vidas restantes
            ValueListenableBuilder<int>(
              valueListenable: lives,
              builder: (context, lives, child) {
                return Row(
                  children: List.generate(
                    3,
                    (index) => Icon(
                      index < lives ? Icons.favorite : Icons.favorite_border,
                      color: const Color(0xffe63946),
                      size: 28,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
