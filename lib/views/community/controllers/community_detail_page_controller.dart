import 'package:f69_app/components/easy_toast.dart';
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/community/comment_send_model.dart';
import 'package:f69_app/model/community/community_info_model.dart';
import 'package:f69_app/model/community/community_model.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommunityDetailPageController extends GetxController {
  var dynamicId = 0.obs;
  var community = CommunityModel.fromJson({}).obs;
  var communityInfoList = <CommunityInfoModel>[].obs;
  var pictures = <String>[].obs;
  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('说点什么…');
  var params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;
  final us = Get.find<UserService>().user;
  var shouldShowDialog = 0.obs;

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      dynamicId.value = int.tryParse(Get.parameters['dynamicId'] ?? '') ?? 0;
      getDynamicInfo(dynamicId.value);
    }
    super.onInit();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
  }

  @override
  void onClose() {
    focusNode.dispose();
    super.onClose();
  }

  Future getDynamicInfo(int dynamicId) async {
    final result = await Api.getDynamicInfo(
      dynamicId: dynamicId,
    );

    if (result != null) {
      community.value = result;

      if (community.value.canWatch != true) {
        if (community.value.dynamicMark == 1) {
          shouldShowDialog.value = 1;
        } else if (community.value.dynamicMark == 2) {
          shouldShowDialog.value = 2;
        }
      }

      communityInfoList.add(
          CommunityInfoModel.addText(0, community.value.contentText ?? ''));

      if (community.value.images != null) {
        for (int i = 0; i < community.value.images!.length; i++) {
          communityInfoList.add(
              CommunityInfoModel.addImage(1, community.value.images![i] ?? ''));
        }
        pictures.value = community.value.images!;
      }

      if (community.value.video != null) {
        communityInfoList
            .add(CommunityInfoModel.addVideo(2, community.value.video!));
      }
    }
  }

  Future handleComment() async {
    params.value.dynamicId = community.value.dynamicId;
    params.value.content = commTextController.text;
    if (params.value.content!.isEmpty) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    try {
      await httpInstance.post(
        url: '/community/dynamic/saveComment',
        body: params.toJson(),
      );
      params.value = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      EasyToast.show('评论成功');
      // ignore: empty_catches
    } catch (e) {}
    commTextController.text = '';
    focusNode.unfocus();
  }

  Future communityAttention(int toUserId, bool isAttention) async {
    final result = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (result) {
      bool isAttention = community.value.isAttention!;
      community.update((data) {
        data?.isAttention = !isAttention;
      });
      community.refresh();
    }
  }

  Future communityPraise(int dynamicId, bool like) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: like,
    );
    if (result) {
      int fakeLikes;
      if (like == true) {
        fakeLikes = community.value.fakeLikes! - 1;
      } else {
        fakeLikes = community.value.fakeLikes! + 1;
      }
      bool isLike = community.value.isLike!;
      community.update((data) {
        data?.fakeLikes = fakeLikes;
        data?.isLike = !isLike;
      });
      community.refresh();
    }
  }

  Future<bool> buyCommunity(int dynamicId) async {
    try {
      final _ = await httpInstance.post(
        url: "community/dynamic/pur",
        body: {
          'dynamicId': dynamicId,
        },
      );

      return true;
    } catch (e) {
      if (((e as Map))['code'] == 1019) {
        return false;
      }
      return true;
    }
  }
}
