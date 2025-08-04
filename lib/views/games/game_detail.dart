import 'dart:ui';

import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/common_permission_alert.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/modules/game_download_link_copy/game_download_link_copy.dart';
import 'package:f69_app/providers/game/detail/detail.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

//  SmartDialog.show(
//     builder: (_) => _buildConfirmPopup(),
//     alignment: Alignment.bottomCenter,
//     tag: _dialogTag,
//   );

class GameDetailViewPage extends ConsumerStatefulWidget {
  const GameDetailViewPage({super.key, required this.id});

  final int id;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _GameDetailViewState();
}

class _GameDetailViewState extends ConsumerState<GameDetailViewPage> {
  final hostTypes = [
    'Android_PC',
    'Android',
    'PC',
    'iOS',
    'Android/iOS',
    '未知',
  ];

//   ALL(0,"Android_Pc"),
// ANDROID(1,"Android"),
// PC(2,"pc"),
// IOS(3, "IOS"),
// ANDROID_IOS(4, "安卓/IOS"),

  bool _isBuying = false;

  final String _dialogTag = 'game_download_link_copy';

  @override
  void initState() {
    super.initState();
    ref.read(gameDetailViewModelProvider.notifier).init(widget.id);
  }

  void _buyGame(int priceGold) async {
    if (_isBuying) {
      return;
    }
    _isBuying = true;

    final gold = Get.find<UserService>().assets.gold ?? 0;

    if (gold < priceGold) {
      permission_alert(Get.context!, desc: "余额不足,请前往充值", oktitle: "去充值",
          okAction: () {
        Get.toWallet();
      });

      _isBuying = false;

      return;
    }

    try {
      SmartDialog.showLoading(msg: '购买中...');
      await ref.read(gameDetailViewModelProvider.notifier).buyGame(widget.id);
      SmartDialog.dismiss();
      SmartDialog.showToast('购买成功点击下方按钮下载', alignment: Alignment.center);

      _isBuying = false;
      ref.read(gameDetailViewModelProvider.notifier).init(widget.id);
    } catch (e) {}
  }

  Widget _buildPCLinkCopyButton(BuildContext context) {
    final gameDetail = ref.watch(gameDetailViewModelProvider);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
      color: COLOR.hexColor('#1c182d'),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(28.5.w)),
        child: GestureDetector(
          onTap: () {
            SmartDialog.show(
              builder: (_) => GameDownloadLinkCopyView(
                  link: gameDetail.pcDownUrl ?? '', tag: _dialogTag),
              alignment: Alignment.center,
              tag: _dialogTag,
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
            color: COLOR.hexColor('#eb29c6'),
            child: Center(
              child: Text('PC链接',
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAndroidLinkCopyButton(BuildContext context) {
    final gameDetail = ref.watch(gameDetailViewModelProvider);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
      color: COLOR.hexColor('#1c182d'),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(28.5.w)),
        child: GestureDetector(
          onTap: () {
            SmartDialog.show(
              builder: (_) => GameDownloadLinkCopyView(
                  link: gameDetail.downUrl ?? '', tag: _dialogTag),
              alignment: Alignment.center,
              tag: _dialogTag,
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
            color: COLOR.hexColor('#eb29c6'),
            child: Center(
              child: Text('安卓链接',
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBuyedView(BuildContext context) {
    final gameDetail = ref.watch(gameDetailViewModelProvider);

    final hostType = gameDetail.hostType;

    if (hostType == 0) {
      return Row(
        children: [
          Expanded(child: _buildAndroidLinkCopyButton(context)),
          Expanded(child: _buildPCLinkCopyButton(context))
        ],
      );
    }
    if (hostType == 1) {
      return _buildAndroidLinkCopyButton(context);
    }
    return _buildPCLinkCopyButton(context);
  }

  Widget _buildBuyButton(BuildContext context) {
    final gameDetail = ref.watch(gameDetailViewModelProvider);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
      color: COLOR.hexColor('#1c182d'),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(28.5.w)),
        child: GestureDetector(
          onTap: () {
            _buyGame(gameDetail.priceGold ?? 0);
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
            color: COLOR.hexColor('#eb29c6'),
            child: Center(
              child: Text('${gameDetail.priceGold}金币解锁游戏',
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottom(BuildContext context) {
    final gameDetail = ref.watch(gameDetailViewModelProvider);
// if (gameDetail.isLock != true)
    return Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: gameDetail.isLock != true
            ? Container(
                color: COLOR.hexColor('#1c182d'),
                padding: EdgeInsets.only(bottom: kIsWeb ? 34.w : 0),
                child: _buildBuyButton(context),
              )
            : Container(
                color: COLOR.hexColor('#1c182d'),
                padding: EdgeInsets.only(bottom: kIsWeb ? 34.w : 0),
                child: _buildBuyedView(context),
              ));
  }

  Widget _buildPictureItem(String src) {
    return Padding(
      padding: EdgeInsets.only(top: 10.w),
      child: ImageView(src: src),
    );
  }

  Widget _buildPictures(BuildContext context) {
    final publicityList = ref.watch(gameDetailViewModelProvider).publicityList;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.w),
      child: Column(
        children:
            publicityList?.map((src) => _buildPictureItem(src)).toList() ?? [],
      ),
    );
  }

  Widget _buildTextContent(BuildContext context) {
    final gameDetail = ref.watch(gameDetailViewModelProvider);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '游戏简介',
            textAlign: TextAlign.left,
            style: TextStyle(
                fontSize: 16.sp,
                color: Colors.white,
                fontWeight: FontWeight.w600),
          ),
          SizedBox(
            height: 6.w,
          ),
          Text(
            gameDetail.gameIntroduction ?? '',
            style: TextStyle(
                fontSize: 13.sp,
                color: Colors.white,
                fontWeight: FontWeight.w400),
          )
        ],
      ),
    );
  }

  Widget _headerInfos(BuildContext context) {
    final gameDetail = ref.watch(gameDetailViewModelProvider);

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          width: 100.w,
          height: 100.w,
          child: AspectRatio(
            aspectRatio: 100 / 100,
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(8)),
              child: ImageView(
                src: gameDetail.coverPicture ?? '',
              ),
            ),
          ),
        ),
        SizedBox(
          width: 10.w,
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(gameDetail.gameName ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 18.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w500)),
              Text('主机类型: ${hostTypes[gameDetail.hostType ?? 3]}',
                  style: TextStyle(
                      fontSize: 13.sp,
                      color: const Color.fromRGBO(255, 255, 255, .6),
                      fontWeight: FontWeight.w500)),
              SizedBox(
                height: 5.w,
              ),
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(8.w)),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
                  color: const Color.fromRGBO(255, 255, 255, .4),
                  child: Text('版本: ${gameDetail.gameLastVersion ?? ''}',
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w500)),
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    final gameDetail = ref.watch(gameDetailViewModelProvider);

    const aspectRatio = 360 / 182;

    return Stack(
      children: [
        AspectRatio(
          aspectRatio: aspectRatio,
          child: ImageView(
            src: gameDetail.coverPicture ?? '',
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: 0,
          child: ClipRRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
              child: Container(
                width: double.infinity, // 设置明确的宽度
                height: double.infinity, // 设置明确的高度
                // color: COLOR.hexColor('#110E1F').withOpacity(0.2), // 设置背景颜色和透明度
                color: Colors.white.withOpacity(0.2),
              ),
            ),
          ),
        ),
        Positioned(
          top: (18 + 24 + 22).w,
          left: 14.w,
          right: 14.w,
          child: _headerInfos(context),
        ),
        Positioned(
          top: 18.w,
          left: 14.w,
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Image.asset(
              AppImagePath.images_ic_back,
              width: 24.w,
              height: 24.w,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final gameDetail = ref.watch(gameDetailViewModelProvider);

    return SafeArea(
        child: Scaffold(
      backgroundColor: const Color.fromRGBO(17, 14, 31, 1.0),
      body: gameDetail.gameId != null
          ? Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      _buildHeader(context),
                      _buildTextContent(context),
                      _buildPictures(context),
                      SizedBox(
                        height: 120.h,
                      ),
                    ],
                  ),
                ),
                _buildBottom(context),
              ],
            )
          : null,
    ));
  }
}
