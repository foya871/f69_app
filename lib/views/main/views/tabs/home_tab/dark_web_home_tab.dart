part of 'home_tab.dart';

class DarkWebHomeTab extends StatelessWidget {
  const DarkWebHomeTab({super.key});

  Widget _buildCover() => Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImagePath.darkweb_bg),
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppImagePath.darkweb_desc_1,
              width: 249.w,
              height: 90.w,
            ),
            18.verticalSpaceFromWidth,
            Image.asset(
              AppImagePath.darkweb_desc_2,
              width: 312.w,
              height: 76.w,
            ),
            52.verticalSpaceFromWidth,
            Image.asset(
              AppImagePath.darkweb_desc_3,
              width: 199.w,
              height: 44.w,
            ),
            13.verticalSpaceFromWidth,
            Image.asset(
              AppImagePath.darkweb_desc_4,
              width: 220.w,
              height: 51.w,
            ),
          ],
        ),
      ).onOpaqueTap(Get.toVip);

  @override
  Widget build(BuildContext context) => Obx(
        () {
          final userService = Get.find<UserService>();
          final content =
              _HomeTab(classifyGetter: Api.fetchDarkWebClassifyList);
          if (userService.isDarkWebVIP) return content;
          return Stack(
            fit: StackFit.expand,
            children: [
              content,
              Positioned.fill(child: _buildCover()),
            ],
          );
        },
      );
}
