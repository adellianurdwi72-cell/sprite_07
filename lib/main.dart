import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:sprite_07/components/player_sprite_sheet_component_animation_full.dart';

void main() async {
  runApp(GameWidget(game: MyGame(),
  focusNode: FocusNode(),
  autofocus: true,));
}

class MyGame extends FlameGame with HasKeyboardHandlerComponents{
  @override
  Future<void> onLoad() async {
    super.onLoad();
    add(PlayerSpriteSheetComponentAnimationFull());
  }
}
