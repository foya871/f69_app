import 'package:f69_app/components/easy_toast.dart';
import 'package:f69_app/components/loadingview/loading_view.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../components/announcement/version_update_box.dart';
import '../../../components/diolog/dialog.dart';
import '../../../http/api/api.dart';
import '../../../services/user_service.dart';
import '../../../utils/color.dart';

class MinenavigationBottom extends StatelessWidget {
  final UserService service;

  const MinenavigationBottom(this.service, {super.key});

  /// 清理图片缓存
  clearImageCacheSize() {
    SmartDialog.showLoading(msg: '清除中...');
    ImageCache imageCache = PaintingBinding.instance.imageCache;
    imageCache.clear();
    SmartDialog.dismiss();
    EasyToast.show("清除成功");
  }

  _checkVersion() async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.checkVersion();
          // return AppUpdateModel.test();
        });
    if (result == null) {
      showToast("您的版本是最新的了!");
      return;
    }
    if (result.hasNewVersion == true) {
      ///
      final force = result.isForceUpdate == true;
      SmartDialog.showLoading(
        clickMaskDismiss: !force,
        animationBuilder: (controller, child, animationParam) =>
            VersionUpdateBox(
          model: result,
          dismiss: () => SmartDialog.dismiss(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    void onCLick(int index) async {
      switch (index) {
        case 1: //分享邀请
          Get.toNamed(Routes.share);
          break;
        case 2: //下载视频
          EasyToast.show('下载视频');
          break;
        case 3: //我的收藏
          if (service.user.loginStatus == 2) {
            Get.toNamed(Routes.loginregist);
            return;
          }
          Get.toNamed(Routes.favorite);
          break;
        case 4: //观看历史
          if (service.user.loginStatus == 2) {
            Get.toNamed(Routes.loginregist);
            return;
          }
          Get.toNamed(Routes.watch);
          break;
        case 5: //我的购买
          if (service.user.loginStatus == 2) {
            Get.toNamed(Routes.loginregist);
            return;
          }
          Get.toNamed(Routes.buy);
          break;
        case 6: //清除缓存
          clearImageCacheSize();
          break;
        case 7: //检查更新
          if (!kIsWeb) {
            _checkVersion();
          }
          break;
        case 8: //找回账号
          Get.toNamed(Routes.retrieveaccount);
          break;
        case 9: //账号凭证
          Get.toNamed(Routes.accountcredentials);
          break;
        case 10: //发布帖子
          Get.toNamed(Routes.minedynamic);
          break;
      }
    }

    return Container(
      padding: EdgeInsets.only(bottom: 10.w, left: 10.w, right: 10.w),
      decoration: BoxDecoration(
        color: COLOR.hexColor('#1c182d'),
        borderRadius: BorderRadius.circular(6.0),
      ),
      width: double.maxFinite,
      height: GetPlatform.isWeb ? 300.w : 450.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: InkWell(
              onTap: () => onCLick(9),
              child: _buldContent(AppImagePath.mine_img_mine_account, "账号凭证"),
            ),
          ),
          !GetPlatform.isWeb
              ? Expanded(
                  child: InkWell(
                    onTap: () => onCLick(8),
                    child: _buldContent(
                        AppImagePath.mine_img_mine_qr_scanner, "找回账号"),
                  ),
                )
              : const SizedBox(height: 0),
          Expanded(
            child: InkWell(
              onTap: () => onCLick(1),
              child: _buldContent(AppImagePath.mine_img_mine_share, "分享邀请"),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => onCLick(10),
              child: _buldContent(AppImagePath.mine_img_mine_post, "发布帖子"),
            ),
          ),
          // GetPlatform.isWeb
          //     ? const SizedBox(
          //         height: 0,
          //       )
          //     : Expanded(
          //         child: InkWell(
          //           onTap: () => onCLick(2),
          //           child: _buldContent(
          //               "assets/mine/img_mine_download.png", "下载视频"),
          //         ),
          //       ),
          Expanded(
            child: InkWell(
              onTap: () => onCLick(3),
              child: _buldContent(AppImagePath.mine_img_mine_collect, "我的收藏"),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => onCLick(4),
              child: _buldContent(AppImagePath.mine_img_mine_history, "观看历史"),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => onCLick(5),
              child: _buldContent(AppImagePath.mine_img_mine_buy, "我的购买"),
            ),
          ),
          !GetPlatform.isWeb
              ? Expanded(
                  child: InkWell(
                    onTap: () => onCLick(6),
                    child:
                        _buldContent(AppImagePath.mine_img_mine_clear, "清除缓存"),
                  ),
                )
              : const SizedBox(height: 0),
          !GetPlatform.isWeb
              ? Expanded(
                  child: InkWell(
                    onTap: () => onCLick(7),
                    child: _buldContent(
                        AppImagePath.mine_img_mine_check_update, "检查更新"),
                  ),
                )
              : const SizedBox(height: 0),
        ],
      ),
    );
  }

  Widget _buldContent(String imgSource, String title) {
    return Container(
      margin: EdgeInsets.only(top: 24.w),
      child: Flex(
        direction: Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Flex(
              direction: Axis.horizontal,
              children: [
                Image.asset(
                  imgSource,
                  width: 24.w,
                  height: 24.w,
                ),
                Padding(padding: EdgeInsets.only(left: 8.w)),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Image.asset(
            AppImagePath.mine_img_mine_right,
            width: 7.w,
            height: 12.w,
          ),
        ],
      ),
    );
  }
}
