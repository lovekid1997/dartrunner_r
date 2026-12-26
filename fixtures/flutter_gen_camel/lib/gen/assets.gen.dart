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

abstract final class Assets {
  /// File path: images/a.png
  static const AssetGenImage imagesA =
      AssetGenImage('images/a.png', size: const Size(12.0, 34.0));

  /// File path: images/b.jpg
  static const AssetGenImage imagesB =
      AssetGenImage('images/b.jpg', size: const Size(56.0, 78.0));

  /// File path: images/binary.vec
  static const SvgGenImage imagesBinary = SvgGenImage.vec('images/binary.vec');

  /// File path: images/broken.png
  static const AssetGenImage imagesBroken = AssetGenImage('images/broken.png');

  /// File path: images/c.gif
  static const AssetGenImage imagesC =
      AssetGenImage('images/c.gif', size: const Size(300.0, 2.0));

  /// File path: images/d.bmp
  static const AssetGenImage imagesD =
      AssetGenImage('images/d.bmp', size: const Size(70000.0, 3.0));

  /// File path: images/drawing.svg
  static const SvgGenImage imagesDrawing =
      SvgGenImage('images/drawing.svg', size: Size(10.0, 20.0));

  /// File path: images/empty.gif
  static const AssetGenImage imagesEmpty = AssetGenImage('images/empty.gif');

  /// File path: images/extended.webp
  static const AssetGenImage imagesExtended =
      AssetGenImage('images/extended.webp', size: const Size(70000.0, 600.0));

  /// File path: images/lossless.webp
  static const AssetGenImage imagesLossless =
      AssetGenImage('images/lossless.webp', size: const Size(400.0, 500.0));

  /// File path: images/lossy.webp
  static const AssetGenImage imagesLossy =
      AssetGenImage('images/lossy.webp', size: const Size(20.0, 30.0));

  /// File path: images/no_size.svg
  static const SvgGenImage imagesNoSize = SvgGenImage('images/no_size.svg');

  /// File path: images/percent.svg
  static const SvgGenImage imagesPercent =
      SvgGenImage('images/percent.svg', size: Size(Infinity, Infinity));

  /// File path: images/text.png
  static const AssetGenImage imagesText = AssetGenImage('images/text.png');

  /// File path: images/turned.jpeg
  static const AssetGenImage imagesTurned =
      AssetGenImage('images/turned.jpeg', size: const Size(56.0, 78.0));

  /// File path: images/units.svg
  static const SvgGenImage imagesUnits =
      SvgGenImage('images/units.svg', size: Size(28.0, 4.0));

  /// File path: images/view_box.svg
  static const SvgGenImage imagesViewBox =
      SvgGenImage('images/view_box.svg', size: Size(24.5, 12.0));

  /// File path: images/w.wbmp
  static const AssetGenImage imagesW = AssetGenImage('images/w.wbmp');

  /// List of all assets
  static List<dynamic> get values => [
        imagesA,
        imagesB,
        imagesBinary,
        imagesBroken,
        imagesC,
        imagesD,
        imagesDrawing,
        imagesEmpty,
        imagesExtended,
        imagesLossless,
        imagesLossy,
        imagesNoSize,
        imagesPercent,
        imagesText,
        imagesTurned,
        imagesUnits,
        imagesViewBox,
        imagesW
      ];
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

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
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
  const SvgGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  }) : _isVecFormat = false;

  const SvgGenImage.vec(
    this._assetName, {
    this.size,
    this.flavors = const {},
  }) : _isVecFormat = true;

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
      colorFilter: colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
