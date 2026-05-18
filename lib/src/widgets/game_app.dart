// Copyright 2023 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../brick_breaker.dart';
import '../config.dart';
import 'overlay_screen.dart';
import 'score_card.dart';

class GameApp extends StatefulWidget {
  const GameApp({super.key});

  @override
  State<GameApp> createState() => _GameAppState();
}

class _GameAppState extends State<GameApp> {
  late final BrickBreaker game;

  @override
  void initState() {
    super.initState();
    game = BrickBreaker();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.pressStart2pTextTheme().apply(
          bodyColor: const Color(0xff184e77),
          displayColor: const Color(0xff184e77),
        ),
      ),
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xffa9d6e5), Color(0xfff2e8cf)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Column(
                  children: [
                    // Se añade las vidas del jugador en el ScoreCard
                    ScoreCard(score: game.score, lives: game.lives),
                    Expanded(
                      child: FittedBox(
                        child: SizedBox(
                          width: gameWidth,
                          height: gameHeight,
                          child: GameWidget(
                            game: game,
                            overlayBuilderMap: {
                              // Se han añadido el color del fondo y un emoji para cada estado
                              PlayState.welcome.name: (context, game) =>
                                  const OverlayScreen(
                                    title: 'PRESS SPACE PLAY',
                                    subtitle: 'Use arrow keys or swipe',
                                    backgroundColor: Color(0xff1a6091),
                                    emoji: '🎮',
                                  ),
                              PlayState.gameOver.name: (context, game) =>
                                  const OverlayScreen(
                                    title: 'GAME OVER',
                                    subtitle: 'Press Space to Play Again',
                                    backgroundColor: Color(0xff9b2226),
                                    emoji: '💀',
                                  ),
                              PlayState.won.name: (context, game) =>
                                  const OverlayScreen(
                                    title: 'YOU WON!!!',
                                    subtitle: 'Press Space to Play Again',
                                    backgroundColor: Color(0xff386641),
                                    emoji: '🏆',
                                  ),
                              // Pantalla de vida perdida 
                              PlayState.lifeLost.name: (context, game) =>
                                  const OverlayScreen(
                                    title: 'VIDA PERDIDA',
                                    subtitle: 'Press Space to Continue',
                                    backgroundColor: Color(0xffe07b39),
                                    emoji: '💔',
                                  ),
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
