/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-25 20:41:21
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-02-27 21:13:32
 * @FilePath: /f69_app/lib/src/utils/partner_jump.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:f69_app/components/loadingview/loading_view.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/advertisements/ad_resp_model.dart';
import 'package:f69_app/model/announcement/app_update.dart';
import 'package:f69_app/model/partner_classify/partner_model.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/file_downloader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:install_plugin/install_plugin.dart';
// import 'package:tuple/tuple.dart';

import '../components/easy_toast.dart';

void partnerJump(
  BuildContext context,
  dynamic model,
  // {ValueCallback<Tuple2<FileDownloaderResult, double>>? complete},
) async {
  var percentage = 0.0.obs;
  var link = "";
  if (model is PartnerModel) {
    link = model.link ?? '';
    if (GetPlatform.isAndroid) {
      link = model.apkLink ?? link;
    }
  } else if (model is AdvertisementInfos) {
    link = model.adJump ?? "";
  } else if (model is AppUpdateModel) {
    link = model.link ?? '';
  }
  if (link.isEmpty) return;
  // final isJHF = link.endsWith(".jhf");
  if (GetPlatform.isAndroid) {
    if (link.isNotEmpty && link.contains(".apk")) {
      ///app内部安装
      final res = await LoadingView.singleton.wrapWidget(
        context: context,
        background: Colors.black.withOpacity(0.5),
        color: Colors.white,
        child: Obx(
          () => Text(
            '下载中:${percentage.value.toStringAsFixed(2)}%',
            style: const TextStyle(color: Colors.white),
          ),
        ),
        asyncFunction: () async {
          final res = await _androidInnerAppDownloadApk(link, (p) {
            // complete?.call(Tuple2(FileDownloaderResult.ing, p));
            percentage.value = p;
          });
          return res;
        },
      );
      if (res == FileDownloaderResult.fail) {
        EasyToast.show("下载失败，请重试!");
        return;
      }

      if (res == FileDownloaderResult.success) {
        final filePath = await filedownloader.fileSavePathForNative(link);
        final insRes = await InstallPlugin.install(filePath);
        EasyToast.show(insRes['isSuccess'] == true
            ? '安装成功'
            : '安装失败:${insRes['errorMessage'] ?? ''}');
        return;
      }
      // complete?.call(Tuple2(res, 100.0));
    } else {
      kAdjump(link, 0);
    }
  } else {
    kAdjump(link, 0);
  }

  if (model is AppUpdateModel) return;
  await httpInstance.post(
    url: 'sys/partner/click/report',
    body: {
      'id': model.id,
    },
  );
}

Future<FileDownloaderResult> _androidInnerAppDownloadApk(
    String apkURL, ValueCallback? percent) async {
  // SmartDialog.showLoading(msg: "下载中:0%", alignment: Alignment.center);
  final res = await filedownloader.downloadMediaFile(apkURL,
      onProgress: (count, total) {
    final percentage = (count / total) * 100.0.toDouble();
    percent?.call(percentage);
  });
  return res;
}
