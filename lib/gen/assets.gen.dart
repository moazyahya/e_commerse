// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/Splash_Screen.png
  AssetGenImage get splashScreen =>
      const AssetGenImage('assets/images/Splash_Screen.png');

  /// File path: assets/images/Splash_Screen_logo.png
  AssetGenImage get splashScreenLogo =>
      const AssetGenImage('assets/images/Splash_Screen_logo.png');

  /// File path: assets/images/TshirtPhoto.png
  AssetGenImage get tshirtPhoto =>
      const AssetGenImage('assets/images/TshirtPhoto.png');

  /// File path: assets/images/cat1.png
  AssetGenImage get cat1 => const AssetGenImage('assets/images/cat1.png');

  /// File path: assets/images/image1.png
  AssetGenImage get image1 => const AssetGenImage('assets/images/image1.png');

  /// File path: assets/images/image2.png
  AssetGenImage get image2 => const AssetGenImage('assets/images/image2.png');

  /// File path: assets/images/image3.png
  AssetGenImage get image3 => const AssetGenImage('assets/images/image3.png');

  /// File path: assets/images/mensPhoto.png
  AssetGenImage get mensPhoto =>
      const AssetGenImage('assets/images/mensPhoto.png');

  /// File path: assets/images/product1.png
  AssetGenImage get product1 =>
      const AssetGenImage('assets/images/product1.png');

  /// File path: assets/images/product2.png
  AssetGenImage get product2 =>
      const AssetGenImage('assets/images/product2.png');

  /// File path: assets/images/product3.png
  AssetGenImage get product3 =>
      const AssetGenImage('assets/images/product3.png');

  /// File path: assets/images/product4.png
  AssetGenImage get product4 =>
      const AssetGenImage('assets/images/product4.png');

  /// File path: assets/images/product5.png
  AssetGenImage get product5 =>
      const AssetGenImage('assets/images/product5.png');

  /// File path: assets/images/product6.png
  AssetGenImage get product6 =>
      const AssetGenImage('assets/images/product6.png');

  /// File path: assets/images/product7.png
  AssetGenImage get product7 =>
      const AssetGenImage('assets/images/product7.png');

  /// File path: assets/images/route_logo.png
  AssetGenImage get routeLogo =>
      const AssetGenImage('assets/images/route_logo.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    splashScreen,
    splashScreenLogo,
    tshirtPhoto,
    cat1,
    image1,
    image2,
    image3,
    mensPhoto,
    product1,
    product2,
    product3,
    product4,
    product5,
    product6,
    product7,
    routeLogo,
  ];
}

class $AssetsSvgGen {
  const $AssetsSvgGen();

  /// File path: assets/svg/add_icon.svg
  String get addIcon => 'assets/svg/add_icon.svg';

  /// File path: assets/svg/cart_icon.svg
  String get cartIcon => 'assets/svg/cart_icon.svg';

  /// File path: assets/svg/delete_icon.svg
  String get deleteIcon => 'assets/svg/delete_icon.svg';

  /// File path: assets/svg/fav_icon.svg
  String get favIcon => 'assets/svg/fav_icon.svg';

  /// File path: assets/svg/fav_icon_selc.svg
  String get favIconSelc => 'assets/svg/fav_icon_selc.svg';

  /// File path: assets/svg/home_icon.svg
  String get homeIcon => 'assets/svg/home_icon.svg';

  /// File path: assets/svg/home_icon_selc.svg
  String get homeIconSelc => 'assets/svg/home_icon_selc.svg';

  /// File path: assets/svg/loved_icon.svg
  String get lovedIcon => 'assets/svg/loved_icon.svg';

  /// File path: assets/svg/menu_icon.svg
  String get menuIcon => 'assets/svg/menu_icon.svg';

  /// File path: assets/svg/menu_icon_selc.svg
  String get menuIconSelc => 'assets/svg/menu_icon_selc.svg';

  /// File path: assets/svg/plus_icon.svg
  String get plusIcon => 'assets/svg/plus_icon.svg';

  /// File path: assets/svg/profile_icon.svg
  String get profileIcon => 'assets/svg/profile_icon.svg';

  /// File path: assets/svg/profile_icon_selc.svg
  String get profileIconSelc => 'assets/svg/profile_icon_selc.svg';

  /// File path: assets/svg/rate_icon.svg
  String get rateIcon => 'assets/svg/rate_icon.svg';

  /// File path: assets/svg/routeLogo.svg
  String get routeLogo => 'assets/svg/routeLogo.svg';

  /// File path: assets/svg/subtract_icon.svg
  String get subtractIcon => 'assets/svg/subtract_icon.svg';

  /// List of all assets
  List<String> get values => [
    addIcon,
    cartIcon,
    deleteIcon,
    favIcon,
    favIconSelc,
    homeIcon,
    homeIconSelc,
    lovedIcon,
    menuIcon,
    menuIconSelc,
    plusIcon,
    profileIcon,
    profileIconSelc,
    rateIcon,
    routeLogo,
    subtractIcon,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsSvgGen svg = $AssetsSvgGen();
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
