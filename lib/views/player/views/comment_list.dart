/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 19:50:08
 * @LastEditTime: 2025-07-02 10:04:35
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/views/player/views/comment_list.dart
 */

import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/diolog/dialog.dart';
import 'package:f69_app/components/loadingview/loading_view.dart';
import 'package:f69_app/components/no_more/no_data.dart';
import 'package:f69_app/components/safe_state.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/initAdvertisementInfo.dart';
import 'package:f69_app/views/player/views/comment_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../http/api/api.dart';
import '../../../model/comment/comment_model.dart';

class PlayerCommentsWidget extends StatefulWidget {
  final int videoId;
  const PlayerCommentsWidget({
    super.key,
    required this.videoId,
  });

  @override
  State<StatefulWidget> createState() {
    return PlayerCommentsState();
  }
}

class PlayerCommentsState extends SafeState<PlayerCommentsWidget> {
  int get _videoId => widget.videoId;

  int _page = 1;
  final _pageSize = 100;
  List<CommentModel> _dataList = [];
  final refreshController = EasyRefreshController();
  CommentModel? selectedItem;
  CommentModel? topModel;

  void _refreshUI() => setState(() {});
  Future<IndicatorResult> onRefreshComments() async {
    _page = 1;
    _dataList.clear();
    final ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.TITLE_CLASS);
    if (ads.isNotEmpty) {
      final models = ads.map((e) => CommentModel.fromAd(e)).toList();
      _dataList.addAll(models);
    }
    final result = await Api.getVideoComment(
        videoId: _videoId, page: _page, pageSize: _pageSize);
    if (result == null) return IndicatorResult.fail;
    if (result.isEmpty) return IndicatorResult.fail;
    _dataList.addAll(result);
    _refreshUI();
    return IndicatorResult.success;
  }

  // 上拉加载更多
  Future<IndicatorResult> onLoadComments() async {
    _page = _page + 1;
    final result = await Api.getVideoComment(
        videoId: _videoId, page: _page, pageSize: _pageSize);
    if (result == null) return IndicatorResult.noMore;
    if (result.isEmpty) return IndicatorResult.noMore;
    _dataList.addAll(result);
    _refreshUI();
    return IndicatorResult.success;
  }

  // 添加评论
  addComments(String content) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.saveVideoComment(
            content: content,
            videoId: _videoId,
            parentId: topModel?.commentId,
            childId: selectedItem?.commentId,
          );
        });
    if (result) {
      showToast('评论成功');
      final fake = CommentModel.makeFake(
        widget.videoId,
        content: content,
        parent: topModel,
        child: selectedItem,
      );
      if (topModel != null && selectedItem != null) {
        CommentModel some =
            _dataList.firstWhere((e) => e.commentId == topModel!.commentId);
        some.replyNum += 1;
        some.replyItems?.add(fake);
      } else {
        if (_dataList.isEmpty) {
          _dataList.add(fake);
        } else {
          _dataList.insert(0, fake);
        }
      }
      _refreshUI();
    }
    reset();
  }

  void reset() {
    selectedItem = null;
    topModel = null;
    controller.text = "";
    node.unfocus();
    _refreshUI();
  }

  Widget _buildTitle() => Text(
        "全部评价${_dataList.length}",
        style: TextStyle(
            color: Colors.white, fontSize: 16.sp, fontWeight: FontWeight.w600),
      );

  _buildCommentList() {
    if (_dataList.isEmpty) return const NoData().sliver;
    return SliverList.builder(
      itemCount: _dataList.length,
      itemBuilder: (context, index) {
        return CommentCell(
          model: _dataList[index],
          tap: (v) {
            /// 回复
            selectedItem = v;
            topModel = v;
            _refreshUI();
          },
          tapList: (m, m1) {
            //m是顶层 m1是parent
            selectedItem = m1;
            topModel = m;
            _refreshUI();
          },
        );
      },
    );
  }

  final controller = TextEditingController();
  final node = FocusNode();

  @override
  void initState() {
    super.initState();
    onRefreshComments();
  }

  @override
  void dispose() {
    controller.dispose();
    node.dispose();
    refreshController.dispose();
    super.dispose();
  }

  ///添加评论
  void sendAction() {
    if (controller.text.isEmpty) {
      node.unfocus();
      return;
    }
    addComments(controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: EasyRefresh.builder(
            onRefresh: onRefreshComments,
            onLoad: onLoadComments,
            controller: refreshController,
            childBuilder: (context, physics) => CustomScrollView(
              physics: physics,
              slivers: <Widget>[
                _buildTitle().sliverBox,
                10.verticalSpace.sliverBox,
                _buildCommentList(),
              ],
            ),
          ),
        ),
        Container(
          color: COLOR.themBgColor,
          child: SafeArea(
            child: Container(
              height: 50,
              color: COLOR.hexColor("#1c182d"),
              child: Container(
                width: 332.w,
                height: 42,
                margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4),
                decoration: BoxDecoration(
                  color: COLOR.hexColor("#494657"),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    10.horizontalSpace,
                    Expanded(
                      child: TextField(
                        focusNode: node,
                        controller: controller,
                        textInputAction: TextInputAction.done,
                        onEditingComplete: () {
                          node.unfocus();
                          sendAction();
                        },
                        cursorColor: Colors.white,
                        decoration: InputDecoration(
                            hintText: selectedItem == null
                                ? "快来说说你的感想吧"
                                : '回复@${selectedItem!.nickName}',
                            hintStyle: kTextStyle(Colors.white, fontsize: 14),
                            focusedBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none),
                      ),
                    ),
                    Image.asset(AppImagePath.player_send,
                            width: 26.w, height: 26.w)
                        .onTap(() {
                      node.unfocus();
                      sendAction();
                    }),
                    10.horizontalSpace,
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
