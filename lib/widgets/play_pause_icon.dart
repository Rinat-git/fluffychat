// SPDX-FileCopyrightText: 2019-Present Christian Kußowski
// SPDX-FileCopyrightText: 2019-Present Contributors to QazChatMatrix
//
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:material_ui/material_ui.dart';
import 'package:qazchatmatrix/config/themes.dart';

class PlayPauseIcon extends StatelessWidget {
  final bool playing;
  final Color? color;

  const PlayPauseIcon({required this.playing, this.color, super.key});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: playing ? 1 : 0),
    duration: FluffyThemes.animationDuration,
    curve: FluffyThemes.animationCurve,
    builder: (context, progress, _) => AnimatedIcon(
      icon: AnimatedIcons.play_pause,
      progress: AlwaysStoppedAnimation(progress),
      color: color,
    ),
  );
}
