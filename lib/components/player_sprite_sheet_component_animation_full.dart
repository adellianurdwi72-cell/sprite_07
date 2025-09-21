import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/flame.dart';
import 'package:flame/sprite.dart';
import 'package:flutter/services.dart';
import 'package:sprite_07/utils/create_animation_by_limit.dart';

class PlayerSpriteSheetComponentAnimationFull extends SpriteAnimationComponent
    with HasGameReference, KeyboardHandler, TapCallbacks {
  late double screenWidth;
  late double screenHeight;

  late double centerX;
  late double centerY;

  final double moveSpeed = 160;

  Vector2 velocity = Vector2.zero();

  final double spriteSheetWidth = 680;
  final double spriteSheetHeight = 472;

  late SpriteAnimation deadAnimation;
  late SpriteAnimation idleAnimation;
  late SpriteAnimation jumpAnimation;
  late SpriteAnimation runAnimation;
  late SpriteAnimation walkAnimation;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    final spriteImage = await Flame.images.load('dinofull.png');
    final spriteSheet = SpriteSheet(
      image: spriteImage,
      srcSize: Vector2(spriteSheetWidth, spriteSheetHeight),
    );

    screenWidth = game.size.x;
    screenHeight = game.size.y;

    size = Vector2(spriteSheetWidth, spriteSheetHeight);

    centerX = (screenWidth / 2) - (spriteSheetWidth / 2);
    centerY = (screenHeight / 2) - (spriteSheetHeight / 2);

    position = Vector2(centerX, centerY);

    deadAnimation = spriteSheet.createAnimationByLimit(
      xInit: 0,
      yInit: 0,
      step: 8,
      sizeX: 5,
      stepTime: .08,
    );
    idleAnimation = spriteSheet.createAnimationByLimit(
      xInit: 1,
      yInit: 2,
      step: 10,
      sizeX: 5,
      stepTime: .08,
    );
    jumpAnimation = spriteSheet.createAnimationByLimit(
      xInit: 3,
      yInit: 0,
      step: 12,
      sizeX: 5,
      stepTime: .08,
    );
    runAnimation = spriteSheet.createAnimationByLimit(
      xInit: 5,
      yInit: 0,
      step: 8,
      sizeX: 5,
      stepTime: .08,
    );
    walkAnimation = spriteSheet.createAnimationByLimit(
      xInit: 6,
      yInit: 2,
      step: 10,
      sizeX: 5,
      stepTime: .08,
    );

    animation = walkAnimation;
  }

  @override
  void update(dt) {
    super.update(dt);
    position += velocity * dt;

    position.x = position.x.clamp(
      (width / 2) - 300,
      (screenWidth - width / 2) + 300,
    );
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    // Arahkan kecepatan ke nol untuk menghentikan pergerakan saat tombol dilepas
    velocity.setZero();

    // Jika ada tombol yang ditekan, atur kecepatan dan animasi
    if (keysPressed.isNotEmpty) {
      if (keysPressed.contains(LogicalKeyboardKey.arrowLeft) ||
          keysPressed.contains(LogicalKeyboardKey.keyA)) {
        velocity.x = -moveSpeed;
        animation = walkAnimation;
        if (scale.x > 0) {
          flipHorizontally(); // Balikkan sprite ke kiri
        }
      } else if (keysPressed.contains(LogicalKeyboardKey.arrowRight) ||
          keysPressed.contains(LogicalKeyboardKey.keyD)) {
        velocity.x = moveSpeed;
        animation = walkAnimation;
        if (scale.x < 0) {
          flipHorizontally(); // Balikkan sprite ke kanan
        }
      }

      // if (keysPressed.contains(LogicalKeyboardKey.arrowUp)) {
      //   velocity.y = -moveSpeed;
      //   animation = walkAnimation;
      // } else if (keysPressed.contains(LogicalKeyboardKey.arrowDown)) {
      //   velocity.y = moveSpeed;
      //   animation = walkAnimation;
      // }
    } else {
      // Jika tidak ada tombol yang ditekan, kembali ke animasi idle
      animation = idleAnimation;
    }

    return true; // Perbaiki: kembalikan `true` untuk mengindikasikan bahwa event telah ditangani
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);

    if (animation == walkAnimation) {
      animation = deadAnimation;
    } else if (animation == deadAnimation) {
      animation = runAnimation;
    } else if (animation == runAnimation) {
      animation = jumpAnimation;
    } else if (animation == jumpAnimation) {
      animation = idleAnimation;
    } else if (animation == idleAnimation) {
      animation = walkAnimation;
    } else {
      animation = idleAnimation;
    }
  }
}
