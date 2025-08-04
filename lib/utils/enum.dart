import 'dart:async';

typedef ValueCallback<T> = void Function(T);
typedef FutureOrValueCallback<T, F> = FutureOr<F> Function(T);
typedef FutureOrPredicate = FutureOr<bool?> Function();

// 视频排序
typedef VideoSortType = int;

abstract class VideoSortTypeEnum {
  static const VideoSortType none = 0;
  static const VideoSortType latest = 1; // 最近更新
  static const VideoSortType mostPlayed = 2; // 最多播放
  static const VideoSortType mostLiked = 3; // 好评榜
  static const VideoSortType yanXuan = 4; //  严选
}

// home的tab 类型
typedef HomeClassifyType = int;

abstract class HomeClassifyTypeEnum {
  static const HomeClassifyType none = -1;
  // 频道列表
  static const HomeClassifyType stations = 0;
  // 频道列表-通知-中间4icon (推荐)
  static const HomeClassifyType stationsByTuiJian = 1;
  // 视频列表
  static const HomeClassifyType videos = 2;
  // 频道列表-演员 (日本)
  static const HomeClassifyType stationsByBlogger = 3;
  // 视频列表-样式同 videos, 服务器需要才保留
  static const HomeClassifyType videosByFree = 4;
  // 视频列表-横板专题(视频通过classifyId获取)
  static const HomeClassifyType videosWithThemeHorizontal = 5;
  // 视频列表-圆专题(视频通过classifyId获取)
  static const HomeClassifyType videosWithThemeCircle = 6;
  // 视频列表-专题视频(视频通过专题获取)
  static const HomeClassifyType videosByThemeCircle = 7;
}

// 频道样式
typedef StationType = int;

abstract class StationTypeEnum {
  static const none = 0;
  static const column2 = 1; // 每行显示2个
  static const column2FirstBig = 2; // 第一个单独占一行，其余每行显示2个
  static const column3 = 3; // 每行显示3个
}

typedef MainTabName = String;

typedef AiTabName = String;

abstract class AiTabNameEnum {
  static const AiTabName index = 'index';
  static const AiTabName cloth = 'cloth';
  static const AiTabName faceImage = 'faceImage';
  static const AiTabName faceVideo = 'faceVideo';
  static const AiTabName faceCustom = 'faceCustom';
}

typedef PaymentType = String;

abstract class PaymentTypeEnum {
  static const PaymentType none = '';
  static const PaymentType balance = '0001';
  static const PaymentType alipay = '1001';
  static const PaymentType wechat = '1002';
  static const PaymentType unionPay = '1003';

  static bool isBalance(PaymentType payment) => payment == balance;
  static bool isAlipay(PaymentType payment) => payment == alipay;
  static bool isWechat(PaymentType payment) => payment == wechat;
  static bool isUnionPay(PaymentType payment) => payment == unionPay;

  static RechType toRechType(PaymentType payment) => switch (payment) {
        balance => RechTypeEnum.gold,
        alipay => RechTypeEnum.alipay,
        wechat => RechTypeEnum.wechat,
        unionPay => RechTypeEnum.unionPay,
        _ => RechTypeEnum.gold,
      };
}

typedef RechType = int;

abstract class RechTypeEnum {
  static const RechType gold = 0; // 余额
  static const RechType alipay = 1; // 支付宝
  static const RechType wechat = 2; // 微信
  static const RechType unionPay = 3; // 云闪付
}

typedef PurType = int;

abstract class PurTypeEnum {
  static const PurType vip = 2;
  static const PurType gold = 3;
  static const PurType ticket = 4;
  static const PurType aiVip = 5;
}

typedef AdPlaceEnum = String;

/**START, INDEXBANNER, DETAILS_PAGE, VIDEO_LIST_INSERT, PLAY_PAGE */
abstract class AdPlaceNameEnum {
  // ignore: constant_identifier_names
  static const AdPlaceEnum INVALID = '';
  // ignore: constant_identifier_names
  static const AdPlaceEnum INDEXBANNER = "INDEXBANNER";
// ignore: constant_identifier_names
  static const AdPlaceEnum START = "START";
// ignore: constant_identifier_names
  static const AdPlaceEnum DETAILS_PAGE = "DETAILS_PAGE";
// ignore: constant_identifier_names
  static const AdPlaceEnum RESOURCE_INSERT = "RESOURCE_INSERT";
  // ignore: constant_identifier_names
  static const AdPlaceEnum AI_BANNER = "AI_BANNER";
  // ignore: constant_identifier_names
  static const AdPlaceEnum PLAY_MARK = 'PLAY_MARK';
  // ignore: constant_identifier_names
  static const AdPlaceEnum VIDEO_PAUSED = 'VIDEO_PAUSED';
  // ignore: constant_identifier_names
  static const AdPlaceEnum INDEX_POP_ICON = 'INDEX_POP_ICON';
  // ignore: constant_identifier_names
  static const AdPlaceEnum MINE_PAGE = 'MINE_PAGE';
  // ignore: constant_identifier_names
  static const AdPlaceEnum SEARCH_BANNER = 'SEARCH_BANNER';

  // ignore: constant_identifier_names
  static const AdPlaceEnum MULTIPLE_ICONS = 'MULTIPLE_ICONS';

  // ignore: constant_identifier_names
  static const AdPlaceEnum COMMUNITY_WORD_INSERT = 'COMMUNITY_WORD_INSERT';

  // ignore: constant_identifier_names
  static const AdPlaceEnum INDEX_RECOMMEND = 'INDEX_RECOMMEND';

  // ignore: constant_identifier_names
  static const AdPlaceEnum VIDEO_LIST_INSERT = 'VIDEO_LIST_INSERT';

  // ignore: constant_identifier_names
  static const AdPlaceEnum BOTTOM_HORIZON = 'BOTTOM_HORIZON';

  // ignore: constant_identifier_names
  static const AdPlaceEnum CORNER_LEVITATE = 'CORNER_LEVITATE';
  // ignore: constant_identifier_names
  static const AdPlaceEnum PLAY_ADVERT = 'PLAY_ADVERT';

  ///弹框
  static const AdPlaceEnum BULLET_WIDGET = 'BULLET_WIDGET';

  //
  static const AdPlaceEnum VIDEO_WIDGET = 'VIDEO_WIDGET';
  // 评论广告
  static const AdPlaceEnum TITLE_CLASS = 'TITLE_CLASS';
}

typedef VideoTypeEnum = int;

///视频类型：0-普通视频 1-VIP视频 2-付费视频
abstract class VideoTypeValueEnum {
  // ignore: constant_identifier_names
  static const VideoTypeEnum Commmon = 0;
  // ignore: constant_identifier_names
  static const VideoTypeEnum VIP = 1;
  // ignore: constant_identifier_names
  static const VideoTypeEnum Pay = 2;
}

///不能关于原因 1-无次数 2-需要付费 3-需要vip 4-无粉丝团门票
typedef VideoReasonTypeEnum = int;

abstract class VideoReasonTypeValueEnum {
  // ignore: constant_identifier_names
  static const VideoReasonTypeEnum HaveNoTimes = 1;
  // ignore: constant_identifier_names
  static const VideoReasonTypeEnum NeedPay = 2;
  // ignore: constant_identifier_names
  static const VideoReasonTypeEnum VIP = 3;
}

// 博主性别
typedef UserGenderType = int;

abstract class UserGenderTypeEnum {
  static const UserGenderType none = 0;
  static const UserGenderType female = 1; // 女
  static const UserGenderType male = 2; // 男
  static const UserGenderType third = 3; // 中性
}

// 视频Mark
typedef VideoMarkType = int;

abstract class VideoMarkTypeEnum {
  static const VideoMarkType none = 0;
  static const VideoMarkType long = 1; // 长视频
  static const VideoMarkType short = 2; // 短视频
  static const VideoMarkType dartWeb = 3; //暗网
}

// 秒杀场次状态
typedef FlashSaleStatus = int;

abstract class FlashSaleStatusEnum {
  static const FlashSaleStatus none = -1;
  static const FlashSaleStatus waiting = 0; // 未开始
  static const FlashSaleStatus ongoing = 1; // 抢购中
  static const FlashSaleStatus finished = 2; // 已结束
}

// 秒杀商品类型
typedef FlashSaleGoodsType = int;

abstract class FlashSaleGoodsTypeEnum {
  static const FlashSaleGoodsType none = 0;
  static const FlashSaleGoodsType video = 1; // 视频
  static const FlashSaleGoodsType vip = 2; // 会员卡
}

typedef UserUpType = int;

///博主类型 1普通up 2-明星 3-出品方
abstract class UserUpTypeEnum {
  static const UserUpType common = 1;
  static const UserUpType star = 2;
  static const UserUpType producer = 3;
}

/// AI绘画tab页样式
typedef AiDrawPromptShowType = int;

abstract class AiDrawPromptShowTypeEnum {
  static const AiDrawPromptShowType none = 0;
  static const AiDrawPromptShowType text = 1; // warp text
  static const AiDrawPromptShowType image = 2; // 一排三个图片
}

// AI 换脸
typedef AiFaceClassifyType = int;

abstract class AiFaceClassifyTypeEnum {
  static const AiFaceClassifyType none = 0;
  static const AiFaceClassifyType image = 1; // 图片
  static const AiFaceClassifyType video = 2; // 视频
}

// AI 申诉状态
typedef AiAppealType = int;

abstract class AiAppealTypeEnum {
  static const AiAppealType none = 0; //未申诉
  static const AiAppealType appeal = 1; // 申诉
  static const AiAppealType repainting = 2; // 重绘中
  static const AiAppealType repaintOk = 3; // 重绘完成
  static const AiAppealType reapintFail = 4; // 重绘失败
  static const AiAppealType reject = 5; // 驳回
  static const AiAppealType kf = 6; // 转人工处理
  static const AiAppealType kfDone = 7; // 人工完成

  static String name(AiAppealType? type) => switch (type) {
        none => '申诉', // 这里状态是未申诉，显示为申诉
        appeal => '申诉中',
        repainting => '重绘中',
        repaintOk => '重绘完成',
        reapintFail => '重绘失败',
        reject => '驳回',
        kf => '人工处理',
        kfDone => '人工完成',
        _ => ''
      };
}

// 服务器有4种状态, 前端只有3种状态
enum AiRecordClientStatus { none, making, success, error }

// AI 记录状态
typedef AiRecordStatus = String;

abstract class AiRecordStatusEnum {
  static const AiRecordStatus none = '';
  static const AiRecordStatus send = 'send'; // 处理中
  static const AiRecordStatus received = 'received'; // 处理中
  static const AiRecordStatus success = 'success'; // 成功
  static const AiRecordStatus error = 'error'; // 失败

  static AiRecordClientStatus to(AiRecordStatus status) {
    return switch (status) {
      send || received => AiRecordClientStatus.making,
      success => AiRecordClientStatus.success,
      error => AiRecordClientStatus.error,
      _ => AiRecordClientStatus.none,
    };
  }
}

// AI消耗类型
enum AiCostType { fail, num, gold }
