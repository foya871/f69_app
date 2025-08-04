/*
 * @Author: wangdazhuang
 * @Date: 2024-08-08 20:57:43
 * @LastEditTime: 2025-06-21 14:45:39
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/components/ImageView.dart
 */
import 'package:cached_network_image/cached_network_image.dart';
// ignore: depend_on_referenced_packages
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart';
import 'package:f69_app/components/custom_image_cache_manager.dart';
import 'package:f69_app/services/storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get/get.dart';

import '../generate/app_image_path.dart';

const _key = 'customCacheKey';

final _defaultCustomCacheManager = DefaultCustomCacheManager(Config(
  _key,
  stalePeriod: const Duration(days: 30),
  maxNrOfCacheObjects: 100,
  repo: GetPlatform.isWeb
      ? NonStoringObjectProvider()
      : JsonCacheInfoRepository(databaseName: _key),
  fileSystem: GetPlatform.isWeb ? MemoryCacheSystem() : IOFileSystem(_key),
  fileService: HttpFileService(),
));

final localStore = Get.find<StorageService>();
var currentDomain = localStore.imgDomain ?? '';
String _imageSrc(String src, {int? clipW}) {
  bool hasHeader = src.startsWith("http");
  if (hasHeader) return src;
  if (currentDomain.endsWith("/") == false) {
    currentDomain = '$currentDomain/';
  }
  final isGif = src.contains(".gif") || src.contains(".webp");
  //默认480
  final clip = isGif || clipW == null ? '' : '_$clipW';
  return '$currentDomain$src$clip';
}

class ImageView extends StatefulWidget {
  final String src;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final BorderRadius? borderRadius;
  final String? defaultPlace;

  ///裁剪参数 一般是 320  ｜ 480
  final int? clipWidth;
  const ImageView(
      {super.key,
      required this.src,
      this.height,
      this.width,
      this.fit = BoxFit.cover,
      this.borderRadius,
      this.clipWidth = 480,
      this.defaultPlace});

  @override
  createState() => _ImageViewState();
}

class _ImageViewState extends State<ImageView> {
  ///默认图
  Widget placeDefaultImage() {
    return ClipRRect(
      borderRadius: widget.borderRadius ?? BorderRadius.zero,
      child: Image.asset(
        widget.defaultPlace ?? AppImagePath.icon_placeholder,
        width: widget.width,
        height: widget.height,
        fit: BoxFit.cover,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.src.isEmpty) {
      return placeDefaultImage();
    }
    if (widget.src.startsWith("assets")) {
      return ClipRRect(
        borderRadius: widget.borderRadius ?? BorderRadius.zero,
        child: Image.asset(
          widget.src,
          width: widget.width,
          height: widget.height,
          fit: widget.fit,
        ),
      );
    }
    final src = _imageSrc(widget.src, clipW: widget.clipWidth);
    final image = CachedNetworkImage(
        fit: widget.fit,
        width: widget.width,
        height: widget.height,
        imageUrl: src,
        cacheKey: src,
        imageRenderMethodForWeb: kIsWeb
            ? ImageRenderMethodForWeb.HttpGet
            : ImageRenderMethodForWeb.HtmlImage,
        cacheManager: _defaultCustomCacheManager,
        placeholder: (context, url) => placeDefaultImage(),
        errorWidget: (context, url, error) => placeDefaultImage());
    if (widget.borderRadius != null) {
      return ClipRRect(
        borderRadius: widget.borderRadius ?? BorderRadius.zero,
        child: image,
      );
    }
    return image;
  }
}

class ImageViewProvider extends CachedNetworkImageProvider {
  ImageViewProvider(
    String src, {
    super.maxHeight,
    super.maxWidth,
    super.scale,
  }) : super(
          _imageSrc(src, clipW: 480),
          cacheKey: _imageSrc(src, clipW: 480),
          cacheManager: _defaultCustomCacheManager,
          imageRenderMethodForWeb: kIsWeb
              ? ImageRenderMethodForWeb.HttpGet
              : ImageRenderMethodForWeb.HtmlImage,
        );
}
