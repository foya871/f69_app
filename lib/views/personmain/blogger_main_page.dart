import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/ad_banner/universal_banner.dart';
import 'package:f69_app/components/easy_button.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/views/personmain/blogger_main_controllers.dart';
import 'package:f69_app/views/personmain/blogger_video_list.dart';
import 'package:f69_app/views/personmain/represent_video_cell.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PersonMainPage extends StatefulWidget {
  const PersonMainPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return PersonMainState();
  }
}

class PersonMainState extends State<PersonMainPage> {
  _buildHeader(PersonMainController vc) {
    return Positioned.fill(
      child: Container(
        color: const Color.fromRGBO(0, 0, 0, 0.5),
        child: Stack(
          children: [
            Positioned(
              left: 10.w,
              top: 45,
              child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
            Positioned(
              bottom: 10,
              left: 10.w,
              right: 10.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 50,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(25),
                          clipBehavior: Clip.hardEdge,
                          child: SizedBox(
                            height: 50,
                            width: 50,
                            child: ImageView(
                              src: vc.userInfo.logo!,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 8.w,
                        ),
                        Expanded(
                          child: Text(
                            vc.userInfo.nickName!,
                            style: kTextStyle(Colors.white,
                                fontsize: 13, weight: FontWeight.w500),
                          ),
                        ),
                        EasyButton(
                          vc.userInfo.attentionHe! ? "已关注" : '关注',
                          width: 60.w,
                          height: 28.w,
                          borderRadius: BorderRadius.circular(14.w),
                          backgroundColor: vc.userInfo.attentionHe!
                              ? COLOR.hexColor("#1c182d")
                              : COLOR.hexColor("#eb29c6"),
                          textStyle: kTextStyle(Colors.white, fontsize: 13),
                          onTap: () async {
                            await vc.focus();
                          },
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    "${vc.userInfo.cityName!} ${vc.userInfo.bust ?? 'B'}罩杯",
                    style: kTextStyle(Colors.white, fontsize: 11),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    "粉丝: ${vc.userInfo.bu!}  视频: ${vc.userInfo.workNum!}  播放: ${Utils.numFmt(vc.userInfo.playNum!)}",
                    style: kTextStyle(Colors.white, fontsize: 11),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  _buildPersonIntro(PersonMainController vc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                "个人简介",
                style: kTextStyle(Colors.white,
                    weight: FontWeight.w500, fontsize: 16),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          vc.userInfo.personSign!.isEmpty
              ? '这个人很懒 什么都没留下'
              : vc.userInfo.personSign!,
          maxLines: 3,
          style: kTextStyle(
            COLOR.hexColor("#a1a2a7"),
            fontsize: 13,
          ),
        ),
      ],
    );
  }

  _buildRepresentWorks(PersonMainController vc) {
    return vc.representWorks.isEmpty
        ? const SizedBox(
            height: 0,
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 15,
              ),
              Text(
                textAlign: TextAlign.left,
                "代表作品(${vc.representWorks.length}部)",
                style: kTextStyle(COLOR.hexColor("#fff"),
                    fontsize: 16, weight: FontWeight.w500),
              ),
              const SizedBox(
                height: 10,
              ),
              SizedBox(
                height: 150,
                child: GridView.builder(
                  itemCount: vc.representWorks.length,
                  scrollDirection: Axis.horizontal,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 1,
                      mainAxisSpacing: 6,
                      crossAxisSpacing: 6,
                      childAspectRatio: 1.5),
                  itemBuilder: (context, index) {
                    return RepresentVideoCell(
                      model: vc.representWorks[index],
                      width: 100,
                      height: 150,
                    );
                  },
                ),
              )
            ],
          );
  }

  _buildAds(PersonMainController vc) {
    return vc.ads.isEmpty
        ? const SizedBox(
            height: 0,
          )
        : const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: UniversalBanner(adress: AdPlaceNameEnum.INDEXBANNER),
          );
  }

  double headerHeight(PersonMainController vc) {
    double gap = 15;
    double h = 190 + gap;
    h += 20;
    h += 20;
    double signH = Utils.heigthOfText(
        vc.userInfo.personSign!.isEmpty
            ? '这个人很懒 什么都没留下'
            : vc.userInfo.personSign!,
        13,
        FontWeight.normal,
        340.w,
        3);
    double representH = vc.representWorks.isEmpty ? 0 : 190;
    double adHeight = vc.ads.isEmpty ? 0 : 100;
    double allWorkstitle = 40;
    double extra = GetPlatform.isWeb ? 40 : 0;
    return h + signH + representH + adHeight + allWorkstitle + extra;
  }

  @override
  void initState() {
    Get.find<PersonMainController>().resetData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = <String>['最多播放', '最多好评', '最多收藏', "最新发布"];
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        backgroundColor: COLOR.themBgColor,
        body: GetBuilder<PersonMainController>(
          builder: (controller) {
            return NestedScrollView(
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) {
                return <Widget>[
                  SliverOverlapAbsorber(
                    handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                        context),
                    sliver: SliverAppBar(
                      automaticallyImplyLeading: false,
                      pinned: true,
                      floating: true,
                      // snap: true,
                      forceElevated: innerBoxIsScrolled,
                      expandedHeight: headerHeight(controller),
                      leading: null,
                      flexibleSpace: FlexibleSpaceBar(
                        background: Column(
                          children: [
                            SizedBox(
                              height: 190,
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: Image.asset(
                                      AppImagePath.player_top_bg,
                                      width: 360.w,
                                      height: 190,
                                    ),
                                  ),
                                  _buildHeader(controller),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildPersonIntro(controller),
                                  _buildRepresentWorks(controller),
                                  _buildAds(controller),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    textAlign: TextAlign.left,
                                    "所有作品",
                                    style: kTextStyle(COLOR.hexColor("#fff"),
                                        fontsize: 16, weight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      bottom: TabBar(
                        tabs:
                            tabs.map((String name) => Tab(text: name)).toList(),
                        dividerHeight: 0,
                        labelColor: COLOR.hexColor("#eb29c6"),
                        unselectedLabelColor: Colors.white,
                        indicatorColor: COLOR.hexColor("#eb29c6"),
                      ),
                    ),
                  ),
                ];
              },
              body: TabBarView(
                children: tabs.map((String name) {
                  return controller.userInfo.userId! == 0
                      ? const Spacer()
                      : BloggerVideoListWidget(
                          type: tabs.indexOf(name) + 1,
                          userId: controller.userInfo.userId!,
                        );
                }).toList(),
              ),
            );
          },
        ),
      ),
    );
  }
}
