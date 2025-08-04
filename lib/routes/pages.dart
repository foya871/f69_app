/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:12
 * @LastEditTime: 2025-06-21 14:04:56
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/routes/pages.dart
 */
import 'package:f69_app/components/image_viewer/image_viewer_bindings.dart';
import 'package:f69_app/components/image_viewer/image_viewer_page.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/views/community/bindins/community_detail_page_bindings.dart';
import 'package:f69_app/views/community/bindins/topic_detail_page_bindings.dart';
import 'package:f69_app/views/community/views/community_detail_page.dart';
import 'package:f69_app/views/community/views/topic_detail_page.dart';
import 'package:f69_app/views/douyin/short_video_player/short_video_player_page.dart';
import 'package:f69_app/views/douyin/short_video_player/short_video_player_page_bindings.dart';
import 'package:f69_app/views/home/bindings/flash_sale/flash_sale_detail_page_bindings.dart';
import 'package:f69_app/views/home/bindings/flash_sale/flash_sale_page_bindings.dart';
import 'package:f69_app/views/home/bindings/jhs/jhs_detail_page_bindings.dart';
import 'package:f69_app/views/home/bindings/jhs/jhs_page_bindings.dart';
import 'package:f69_app/views/home/bindings/purchases/my_purchase_page_bindings.dart';
import 'package:f69_app/views/home/bindings/station/station_detail_page_bindings.dart';
import 'package:f69_app/views/home/bindings/theme/theme_bindings.dart';
import 'package:f69_app/views/home/views/flash_sale/flash_sale_detail_page.dart';
import 'package:f69_app/views/home/views/flash_sale/flash_sale_page.dart';
import 'package:f69_app/views/home/views/jhs/jhs_detail_page.dart';
import 'package:f69_app/views/home/views/jhs/jhs_page.dart';
import 'package:f69_app/views/home/views/menu/home_menu.dart';
import 'package:f69_app/views/home/views/purchases/my_purchase_page.dart';
import 'package:f69_app/views/home/views/station/station_detail_page.dart';
import 'package:f69_app/views/home/views/theme/theme_page.dart';
import 'package:f69_app/views/main/bindings/main_bindings.dart';
import 'package:f69_app/views/main/views/main_page.dart';
import 'package:f69_app/views/mine/attention/bindings/attention_page_binding.dart';
import 'package:f69_app/views/mine/attention/views/attention_page.dart';
import 'package:f69_app/views/mine/favorite/bindings/favorite_page_binding.dart';
import 'package:f69_app/views/mine/favorite/views/favorite_page.dart';
import 'package:f69_app/views/mine/frontpage/account_credentials_page.dart';
import 'package:f69_app/views/mine/frontpage/bindings/announcement/announcement_list_page_bindings.dart';
import 'package:f69_app/views/mine/frontpage/controller/daily_signin_page_controller.dart';
import 'package:f69_app/views/mine/frontpage/controller/mine_dynamic_page_controller.dart';
import 'package:f69_app/views/mine/frontpage/daily_signin_page.dart';
import 'package:f69_app/views/mine/frontpage/edituser_name_page.dart';
import 'package:f69_app/views/mine/frontpage/edituserinfo_page.dart';
import 'package:f69_app/views/mine/frontpage/edituserintroduction_page.dart';
import 'package:f69_app/views/mine/frontpage/login_register_page.dart';
import 'package:f69_app/views/mine/frontpage/mine_dynamic_page.dart';
import 'package:f69_app/views/mine/frontpage/mine_message_page.dart';
import 'package:f69_app/views/mine/frontpage/mine_retrieve_account.dart';
import 'package:f69_app/views/mine/frontpage/official_announcement_page.dart';
import 'package:f69_app/views/mine/frontpage/qr_code_scanner.dart';
import 'package:f69_app/views/mine/frontpage/setting_account_pwd_page.dart';
import 'package:f69_app/views/mine/recharge/bindings/recharge_page_binding.dart';
import 'package:f69_app/views/mine/recharge/views/recharge_hint_page.dart';
import 'package:f69_app/views/mine/recharge/views/recharge_page.dart';
import 'package:f69_app/views/mine/record/bindings/recharge_record_binding.dart';
import 'package:f69_app/views/mine/record/bindings/share_record_binding.dart';
import 'package:f69_app/views/mine/record/bindings/vip_record_binding.dart';
import 'package:f69_app/views/mine/record/views/recharge_record_page.dart';
import 'package:f69_app/views/mine/record/views/share_record_page.dart';
import 'package:f69_app/views/mine/record/views/vip_record_page.dart';
import 'package:f69_app/views/mine/share/bindings/share_page_binding.dart';
import 'package:f69_app/views/mine/share/views/share_page.dart';
import 'package:f69_app/views/mine/vip/bindings/vip_page_binding.dart';
import 'package:f69_app/views/mine/vip/views/vip_page.dart';
import 'package:f69_app/views/mine/watch/bindings/watch_video_page_binding.dart';
import 'package:f69_app/views/mine/watch/views/watch_video_page.dart';
import 'package:f69_app/views/no_signal/no_signal.dart';
import 'package:f69_app/views/personmain/blogger_main_bindings.dart';
import 'package:f69_app/views/personmain/blogger_main_page.dart';
import 'package:f69_app/views/player/common_player_page.dart';
import 'package:f69_app/views/player/video_play_page.dart';
import 'package:f69_app/views/resource/resource_release_controller.dart';
import 'package:f69_app/views/resource/resource_release_page.dart';
// import 'package:f69_app/src/views/products/product_detil_page.dart';
// import 'package:f69_app/src/views/resource/resource_detail_page.dart';
import 'package:f69_app/views/search/creator/creator_list_page.dart';
import 'package:f69_app/views/search/producer/producer_page.dart';
import 'package:f69_app/views/search/result/search_result_bindings.dart';
import 'package:f69_app/views/search/result/search_result_page.dart';
import 'package:f69_app/views/search/search_page.dart';
import 'package:f69_app/views/search/search_page_bindings.dart';
import 'package:f69_app/views/search/starlist/star_list_page.dart';
import 'package:f69_app/views/videotag/short_tag_detail_page/short_tag_detail_page.dart';
import 'package:f69_app/views/videotag/short_tag_detail_page/short_tag_detail_page_bindings.dart';
import 'package:f69_app/views/videotag/tag_videos.dart';
import 'package:f69_app/views/videotag/video_tag.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../launch_page.dart';
import '../views/mine/frontpage/controller/mine_purchases_dynamic_controller.dart';
import '../views/mine/frontpage/controller/mine_purchases_game_controller.dart';
import '../views/mine/frontpage/controller/mine_purchases_product_controller.dart';
import '../views/mine/frontpage/controller/mine_purchases_video_controller.dart';
import '../views/mine/frontpage/mine_purchases_tab_page.dart';
import '../views/no_signal/no_net_work_page.dart';
import '../views/player/controllers/common_video_play_controller.dart';
import '../views/player/controllers/video_play_controller.dart';

class Pages {
  Pages._();

  // static final resourceTabPages = [
  //   GetPage(name: Routes.resourceDetail, page: () => const ResourceDetailViewPage()),

  // ];

  static final pages = [
    GetPage(name: Routes.no_net_work, page: () => const NoNetWorkPage()),
    GetPage(name: Routes.noSignal, page: () => const NoSignalPage()),
    GetPage(
      name: Routes.main,
      page: () => const MainPage(),
      binding: MainBindings(),
    ),
    GetPage(
      name: Routes.launch,
      page: () => const LaunchPage(),
    ),
    GetPage(
      name: Routes.videoplay,
      page: () => const VideoPlayPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<VideoPlayController>(() => VideoPlayController());
      }),
    ),
    GetPage(
      name: Routes.search,
      page: () => const SearchPage(),
      binding: SearchPageBindings(),
    ),
    GetPage(
      name: Routes.homemenu,
      page: () => const HomeMenu(),
    ),
    GetPage(
      name: Routes.searchresult,
      page: () => const SearchResultPage(),
      binding: SearchResultBindings(),
    ),
    GetPage(name: Routes.videotag, page: () => const VideoTag()),
    GetPage(
      name: Routes.producer,
      page: () => const ProducerPage(),
    ),
    GetPage(
      name: Routes.creatorlist,
      page: () => const CreatorListPage(),
    ),
    GetPage(
      name: Routes.starlist,
      page: () => const StarListPage(),
    ),
    GetPage(
      name: Routes.jhs,
      page: () => const JhsPage(),
      binding: JhsPageBindings(),
    ),
    GetPage(
      name: Routes.jhsDetail,
      page: () => const JhsDetailPage(),
      binding: JhsDetailPageBindings(),
    ),
    GetPage(
      name: Routes.personmain,
      page: () => const PersonMainPage(),
      binding: PersonMainBindings(),
    ),
    GetPage(
      name: Routes.flashSale,
      page: () => const FlashSalePage(),
      binding: FlashSalePageBindings(),
    ),
    GetPage(
      name: Routes.flashSaleDetail,
      page: () => const FlashSaleDetailPage(),
      binding: FlashSaleDetailPageBindings(),
    ),
    GetPage(
      name: Routes.myPurchase,
      page: () => const MyPurchasePage(),
      binding: MyPurchasePageBindings(),
    ),
    GetPage(
      name: Routes.vip,
      page: () => const VipPage(),
      binding: VipPageBinding(),
    ),
    GetPage(
      name: Routes.tagvideos,
      page: () => const TagVideos(),
    ),
    GetPage(
      name: Routes.recharge,
      page: () => const RechargePage(),
      binding: RechargePageBinding(),
    ),
    GetPage(
      name: Routes.annews,
      page: () => const OfficialAnnouncementPage(),
      binding: AnnouncementListPageBindings(),
    ),
    GetPage(
      name: Routes.vipRecord,
      page: () => const VipRecordPage(),
      binding: VipRecordBinding(),
    ),
    GetPage(
      name: Routes.flashSale,
      page: () => const FlashSalePage(),
      binding: FlashSalePageBindings(),
    ),
    GetPage(
      name: Routes.commonplayer,
      page: () => const CommonPlayerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CommonVideoPlayerController>(
            () => CommonVideoPlayerController());
      }),
    ),
    GetPage(
      name: Routes.rechargeRecord,
      page: () => const RechargeRecordPage(),
      binding: RechargeRecordBinding(),
    ),
    GetPage(
      name: Routes.share,
      page: () => SharePage(),
      binding: SharePageBinding(),
    ),
    GetPage(
      name: Routes.shareRecord,
      page: () => const ShareRecordPage(),
      binding: ShareRecordBinding(),
    ),
    GetPage(
      name: Routes.stationDetail,
      page: () => const StationDetailPage(),
      binding: StationDetailPageBindings(),
    ),
    GetPage(
      name: Routes.favorite,
      page: () => FavoritePage(),
      binding: FavoritePageBinding(),
    ),
    GetPage(
      name: Routes.watch,
      page: () => const WatchVideoPage(),
      binding: WatchVideoPageBinding(),
    ),
    GetPage(
      name: Routes.buy,
      page: () => const MinePurchasesTabPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MinePurchasesVideoController>(
            () => MinePurchasesVideoController());
        Get.lazyPut<MinePurchasesDynamicController>(
            () => MinePurchasesDynamicController());
        Get.lazyPut<MinePurchasesGameController>(
            () => MinePurchasesGameController());
        Get.lazyPut<MinePurchasesProductController>(
            () => MinePurchasesProductController());
      }),
    ),
    GetPage(
      name: Routes.attention,
      page: () => AttentionPage(),
      binding: AttentionPageBinding(),
    ),
    GetPage(
      name: Routes.loginregist,
      page: () => const LoginRegisterPage(),
    ),
    GetPage(
      name: Routes.minemessagepage,
      page: () => const MineMessagePage(),
    ),
    GetPage(
      name: Routes.accountcredentials,
      page: () => const AccountCredentialsPage(),
    ),
    GetPage(
      name: Routes.editusername,
      page: () => const EdituserNamePage(),
    ),
    GetPage(
      name: Routes.edituserintroduction,
      page: () => const EditUserIntroductionPage(),
    ),
    GetPage(
      name: Routes.settingaccountpwd,
      page: () => const SettingAccountPwdPage(),
    ),
    GetPage(
      name: Routes.edituserinfo,
      page: () => const EditUserInfoPage(),
    ),
    GetPage(
      name: Routes.imageviewer,
      page: () => const ImageViewer(),
      binding: ImageViewerBindings(),
    ),
    GetPage(
      name: Routes.rechargehint,
      page: () => const RechargeHintPage(),
    ),
    GetPage(
      name: Routes.retrieveaccount,
      page: () => const MineRetrieveAccount(),
    ),
    GetPage(
      name: Routes.scannercode,
      page: () => ScanPage(),
    ),
    GetPage(
      name: Routes.theme,
      page: () => const ThemePage(),
      binding: ThemeBindings(),
    ),
    GetPage(
      name: Routes.siginin,
      page: () => const DailySignInPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DailySigninPageController>(
            () => DailySigninPageController());
      }),
    ),
    GetPage(
      name: Routes.resourceReleasePage,
      page: () => const ResourceReleasePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ResourceReleaseController>(
            () => ResourceReleaseController());
      }),
    ),
    GetPage(
      popGesture: kIsWeb ? false : true,
      name: Routes.topicDetail,
      page: () => const TopicDetailPage(),
      binding: TopicDetailPageBinding(),
    ),
    GetPage(
      name: Routes.minedynamic,
      page: () => const MineDynamicPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MineDynamicPageController>(
            () => MineDynamicPageController());
      }),
    ),
    GetPage(
      popGesture: kIsWeb ? false : true,
      name: Routes.communityDetail,
      page: () => const CommunityDetailPage(),
      binding: CommunityDetailPageBindings(),
    ),
    ...shortVideoRelated,
  ];

  static final shortVideoRelated = <GetPage>[
    GetPage(
      name: Routes.shortvideoplayer,
      page: () => const ShortVideoPlayerPage.local(),
      binding: ShortVideoPlayerPageBindings(),
    ),
    GetPage(
      name: Routes.shortTagDetail,
      page: () => const ShortTagDetailPage(),
      binding: ShortTagDetailPageBindings(),
    ),
  ];
}
