import 'package:f69_app/model/advertisements/ad_resp_model.dart';
import 'package:get/get.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../../services/user_service.dart';

class CommentModel {
  int beUserId;
  String beUserName;
  int commentId;
  String content;
  String createdAt;
  RxInt fakeLikes;
  String id;
  String img;
  RxBool isLike;
  bool jump;
  int jumpType;
  String jumpUrl;
  String logo;
  String nickName;
  bool officialComment;
  int parentId;
  int replyNum;
  int type;
  int userId;
  int videoId;
  int vipType;
  List<CommentModel>? replyItems;
  AdvertisementInfos? ad;

  CommentModel.empty() : this.fromJson({});

  CommentModel.fromAd(AdvertisementInfos v)
      : ad = v,
        beUserId = 0,
        beUserName = '',
        commentId = 0,
        content = '',
        createdAt = '',
        fakeLikes = 0.obs,
        id = "",
        img = "",
        isLike = false.obs,
        jump = false,
        jumpType = 0,
        jumpUrl = '',
        logo = '',
        nickName = "",
        officialComment = false,
        parentId = 0,
        replyNum = 0,
        type = 0,
        userId = 0,
        videoId = 0,
        vipType = 0,
        replyItems = [];

  CommentModel.fromJson(Map<String, dynamic> json)
      : beUserId = json.asInt('beUserId'),
        beUserName = json.asString('beUserName'),
        commentId = json.asInt('commentId'),
        content = json.asString('content'),
        createdAt = json.asString('createdAt'),
        fakeLikes = json.asInt('fakeLikes').obs,
        id = json.asString('id'),
        img = json.asString('img'),
        isLike = json.asBool('isLike').obs,
        jump = json.asBool('jump'),
        jumpType = json.asInt('jumpType'),
        jumpUrl = json.asString('jumpUrl'),
        logo = json.asString('logo'),
        nickName = json.asString('nickName'),
        officialComment = json.asBool('officialComment'),
        parentId = json.asInt('parentId'),
        replyNum = json.asInt('replyNum'),
        type = json.asInt('type'),
        userId = json.asInt('userId'),
        videoId = json.asInt('videoId'),
        vipType = json.asInt('vipType'),
        replyItems = json.asList<CommentModel>(
          'replyItems',
          (v) => CommentModel.fromJson(Map<String, dynamic>.from(v)),
        );
  static toBean(Map<String, dynamic> json) => CommentModel.fromJson(json);

  bool get isFake => commentId < 0;
  bool get hasParent => parentId == 0;
  bool get isAd => ad != null;

  static CommentModel makeFake(
    int videoId, {
    required String content,
    CommentModel? parent,
    CommentModel? child,
  }) {
    if (parent == null) {
      return makeFakeAfterReplyVideo(videoId, content: content);
    } else {
      if (child == null) {
        return makeFakeAfterReplyParent(
          videoId,
          parent: parent,
          content: content,
        );
      } else {
        return makeFakeAfterReplyChild(
          videoId,
          parent: parent,
          child: child,
          content: content,
        );
      }
    }
  }

  // 回复视频
  static CommentModel makeFakeAfterReplyVideo(int videoId,
      {required String content}) {
    final fake = CommentModel.empty();
    final user = Get.find<UserService>().user;
    final now = DateTime.now();
    fake.commentId = -1 * now.millisecondsSinceEpoch;
    fake.content = content;
    fake.createdAt = now.toString();
    fake.logo = user.logo ?? '';
    fake.nickName = user.nickName ?? '';
    fake.type = 1;
    fake.userId = user.userId ?? 0;
    fake.videoId = videoId;
    return fake;
  }

  // 回复主评论
  static CommentModel makeFakeAfterReplyParent(int videoId,
      {required CommentModel parent, required String content}) {
    final fake = makeFakeAfterReplyVideo(videoId, content: content);
    fake.beUserId = parent.userId;
    fake.beUserName = parent.nickName;
    fake.parentId = parent.commentId;
    fake.type = 2;

    parent.replyNum++;
    return fake;
  }

  // 回复子评论
  static CommentModel makeFakeAfterReplyChild(int videoId,
      {required CommentModel parent,
      required CommentModel child,
      required String content}) {
    final fake = makeFakeAfterReplyParent(
      videoId,
      parent: parent,
      content: content,
    );
    fake.beUserId = child.userId;
    fake.beUserName = child.nickName;

    child.replyNum++; // ?? 貌似没用!
    return fake;
  }
}
