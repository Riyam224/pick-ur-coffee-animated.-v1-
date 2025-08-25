// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsCoffeeGen {
  const $AssetsCoffeeGen();

  /// File path: assets/coffee/Vector.svg
  SvgGenImage get vector => const SvgGenImage('assets/coffee/Vector.svg');

  /// File path: assets/coffee/cart.png
  AssetGenImage get cart => const AssetGenImage('assets/coffee/cart.png');

  /// Directory path: assets/coffee/drinks
  $AssetsCoffeeDrinksGen get drinks => const $AssetsCoffeeDrinksGen();

  /// Directory path: assets/coffee/logo
  $AssetsCoffeeLogoGen get logo => const $AssetsCoffeeLogoGen();

  /// List of all assets
  List<dynamic> get values => [vector, cart];
}

class $AssetsPizzasGen {
  const $AssetsPizzasGen();

  /// File path: assets/pizzas/midnight.png
  AssetGenImage get midnight =>
      const AssetGenImage('assets/pizzas/midnight.png');

  /// File path: assets/pizzas/pepperoni.png
  AssetGenImage get pepperoni =>
      const AssetGenImage('assets/pizzas/pepperoni.png');

  /// File path: assets/pizzas/scale.png
  AssetGenImage get scale => const AssetGenImage('assets/pizzas/scale.png');

  /// File path: assets/pizzas/shrimp.png
  AssetGenImage get shrimp => const AssetGenImage('assets/pizzas/shrimp.png');

  /// List of all assets
  List<AssetGenImage> get values => [midnight, pepperoni, scale, shrimp];
}

class $AssetsCoffeeDrinksGen {
  const $AssetsCoffeeDrinksGen();

  /// File path: assets/coffee/drinks/Banana.png
  AssetGenImage get banana =>
      const AssetGenImage('assets/coffee/drinks/Banana.png');

  /// File path: assets/coffee/drinks/Brownie Island.png
  AssetGenImage get brownieIsland =>
      const AssetGenImage('assets/coffee/drinks/Brownie Island.png');

  /// File path: assets/coffee/drinks/Chocolate.png
  AssetGenImage get chocolate =>
      const AssetGenImage('assets/coffee/drinks/Chocolate.png');

  /// File path: assets/coffee/drinks/Ellipse 2.png
  AssetGenImage get ellipse2 =>
      const AssetGenImage('assets/coffee/drinks/Ellipse 2.png');

  /// File path: assets/coffee/drinks/Peanut Butter.png
  AssetGenImage get peanutButter =>
      const AssetGenImage('assets/coffee/drinks/Peanut Butter.png');

  /// File path: assets/coffee/drinks/Salted Caramel.png
  AssetGenImage get saltedCaramel =>
      const AssetGenImage('assets/coffee/drinks/Salted Caramel.png');

  /// File path: assets/coffee/drinks/Strawberry.png
  AssetGenImage get strawberry =>
      const AssetGenImage('assets/coffee/drinks/Strawberry.png');

  /// File path: assets/coffee/drinks/burger.png
  AssetGenImage get burger =>
      const AssetGenImage('assets/coffee/drinks/burger.png');

  /// File path: assets/coffee/drinks/carmel.png
  AssetGenImage get carmel =>
      const AssetGenImage('assets/coffee/drinks/carmel.png');

  /// File path: assets/coffee/drinks/chicken.png
  AssetGenImage get chicken =>
      const AssetGenImage('assets/coffee/drinks/chicken.png');

  /// File path: assets/coffee/drinks/shadow.png
  AssetGenImage get shadow =>
      const AssetGenImage('assets/coffee/drinks/shadow.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    banana,
    brownieIsland,
    chocolate,
    ellipse2,
    peanutButter,
    saltedCaramel,
    strawberry,
    burger,
    carmel,
    chicken,
    shadow,
  ];
}

class $AssetsCoffeeLogoGen {
  const $AssetsCoffeeLogoGen();

  /// File path: assets/coffee/logo/logo.png
  AssetGenImage get logo => const AssetGenImage('assets/coffee/logo/logo.png');

  /// List of all assets
  List<AssetGenImage> get values => [logo];
}

class Assets {
  const Assets._();

  static const $AssetsCoffeeGen coffee = $AssetsCoffeeGen();
  static const $AssetsPizzasGen pizzas = $AssetsPizzasGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
