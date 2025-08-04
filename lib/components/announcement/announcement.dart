/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 10:02:57
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-02 14:06:03
 * @FilePath: /f69_app/lib/components/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/model/activity/activity_model.dart';
import 'package:f69_app/model/advertisements/ad_resp_model.dart';
import 'package:f69_app/model/announcement/app_update.dart';
import 'package:f69_app/model/announcement/announcement.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/initAdvertisementInfo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import '../../http/api/api.dart';
import '../../http/service/api_service.dart';
import 'notice_box.dart';
import 'version_update_box.dart';

void showAllEntranceAds(
    {bool? justBullet = false, VoidCallback? dismissAction}) async {
  ValueNotifier<int> acitveIdx = ValueNotifier(0);
  List<Widget> _toastList = [];
  AppUpdateModel? updateModel;

  void _dismissOrNextAction() {
    if (acitveIdx.value == _toastList.length - 1) {
      SmartDialog.dismiss();
      if (justBullet == true) {
        dismissAction?.call();
      }
    } else {
      acitveIdx.value += 1;
    }
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildOpenScreenAds(List<AdvertisementInfos> ads) {
    final gap = 8.w;
    final itemW = (330.w - 28.w - 24.w) / 4.0;
    return SizedBox(
        width: 330.w,
        height: 630.w,
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                padding: EdgeInsets.only(
                    top: 120.w, bottom: 12.w, left: 7.w, right: 7.w),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppImagePath.images_open_ads_bg),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.only(top: 10.w, left: 7.w, right: 7.w),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(
                      12.w,
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: ads.map((v) {
                        return SizedBox(
                          width: itemW,
                          child: Column(
                            children: [
                              ImageView(
                                  width: itemW,
                                  height: itemW,
                                  src: v.adImage ?? '',
                                  borderRadius: BorderRadius.circular(5.w)),
                              4.verticalSpaceFromWidth,
                              Text(
                                '${v.adName}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: Colors.white, fontSize: 13.w),
                              )
                            ],
                          ).onOpaqueTap(() {
                            kAdjump(v, v.adId ?? 0);
                          }),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 15.w,
              top: 40.w,
              child: Image.asset(
                AppImagePath.images_cancel,
                width: 29.w,
                height: 29.w,
              ).onTap(_dismissOrNextAction),
            )
          ],
        ));
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildActivityUI(ActivityModel activity) {
    return Container(
      width: 300.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, index) {
                return ImageView(
                  src: activity.coverPicture ?? '',
                  width: 300.w,
                ).onTap(() => kAdjump(activity.actUrl, activity.actId));
              }),
          10.verticalSpaceFromWidth,
          const Icon(
            size: 40,
            Icons.highlight_off,
            color: Colors.white,
          ).onTap(_dismissOrNextAction),
        ],
      ),
    );
  }

  Widget _buildVerticalAds(List<AdvertisementInfos> models) {
    return Container(
      width: 330.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            constraints: BoxConstraints(
                maxHeight: 460.w, minWidth: 330.w, maxWidth: 330.w),
            child: SingleChildScrollView(
              child: Wrap(
                runSpacing: 5.w,
                children: models
                    .map((e) => ImageView(
                          src: e.adImage ?? '',
                          width: 330.w,
                          height: 150.w,
                          borderRadius: BorderRadius.circular(5.w),
                        ).onTap(() => kAdjump(e.adJump, e.adId)))
                    .toList(),
              ),
            ),
          ),
          10.verticalSpaceFromWidth,
          Icon(
            size: 40.w,
            Icons.cancel,
            color: Colors.white,
          ).onTap(_dismissOrNextAction)
        ],
      ),
    );
  }

  // ignore: no_leading_underscores_for_local_identifiers

  //系统更新
  if (!kIsWeb && justBullet == false) {
    updateModel = await Api.checkVersion();
    // updateModel = AppUpdateModel.test();
    if (updateModel != null && updateModel.hasNewVersion == true) {
      _toastList.add(
        VersionUpdateBox(model: updateModel, dismiss: _dismissOrNextAction),
      );
    }
  }

  //公告
  if (justBullet == false) {
    AnnouncementModel? model = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    // final model = AnnouncementModel.test();
    if (model != null) {
      _toastList.add(NoticeBox(
        model: model,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  ///开屏广告
  if (justBullet == false) {
    final openAds =
        initSequenceAdvertisementInfo(AdPlaceNameEnum.INDEX_POP_ICON);
    if (openAds.isNotEmpty) {
      _toastList.add(_buildOpenScreenAds(openAds));
    }
  }
  //活动
  final actList = initSequenceAdvertisementInfo(AdPlaceNameEnum.BULLET_WIDGET);
  if (actList.isNotEmpty) {
    final items = actList.slices(3).toList();
    if (items.isNotEmpty) {
      if (justBullet == true) {
        ///只弹第一组
        _toastList.add(_buildVerticalAds(items[0]));
      } else {
        for (List<AdvertisementInfos> arr in items) {
          _toastList.add(_buildVerticalAds(arr));
        }
      }
    }
  }

  stackDialog({
    bool clickMaskDismiss = false,
    double width = double.infinity,
    double height = double.infinity,
  }) async {
    SmartDialog.show(
        builder: (_) {
          return BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
            child: ValueListenableBuilder(
                valueListenable: acitveIdx,
                builder: (context, value, child) {
                  return _toastList[value];
                }),
          );
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: () {
          if (!kIsWeb &&
              updateModel != null &&
              updateModel.hasNewVersion == true &&
              updateModel.isForceUpdate == true) {
            return;
          }
          _dismissOrNextAction();
        });
  }

  if (_toastList.isEmpty) return;
  await stackDialog();
}
