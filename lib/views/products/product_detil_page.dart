import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/modules/product_detail/order_confirm.dart';
import 'package:f69_app/modules/product_list/product_recommend_list.dart';
import 'package:f69_app/providers/product/product_detail/product_detail.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

class ProductDetilViewPage extends ConsumerStatefulWidget {
  const ProductDetilViewPage({super.key, required this.id});

  final int id;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ProductDetilViewState();
}

class _ProductDetilViewState extends ConsumerState<ProductDetilViewPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    ref.read(productDetailViewModelProvider.notifier).init(widget.id);
  }

  final bool _isLikeUpdateing = false;

  final String _dialogTag = 'product_detail_dialog';

  Widget _buildHeader(BuildContext context) {
    final bgImgs = ref.watch(productDetailViewModelProvider).bgImgs ?? [];

    return Column(
      children: [
        Stack(
          children: [
            AspectRatio(
              aspectRatio: 360 / 440,
              child: PageView.builder(
                controller: _pageController,
                itemCount: bgImgs.length,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                itemBuilder: (context, index) {
                  return ImageView(
                    src: bgImgs[index].url ?? '',
                  );
                },
              ),
            ),
            Positioned(
              bottom: 18.w,
              right: 14.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.w),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(0, 0, 0, .4),
                  borderRadius: BorderRadius.circular(10.w),
                ),
                child: Text(
                  '${_currentPage + 1}/${bgImgs.length}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.white,
                  ),
                ),
              ),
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
            Positioned(
              top: 18.w,
              right: 14.w,
              child: GestureDetector(
                onTap: () {
                  // Navigator.pop(context);
                },
                child: Image.asset(
                  AppImagePath.images_ic_search,
                  width: 24.w,
                  height: 24.w,
                ),
              ),
            )
          ],
        ),
      ],
    );
  }

  Widget _buildInfo(BuildContext context) {
    final productDetail = ref.watch(productDetailViewModelProvider);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.ideographic,
            children: [
              Text(
                '金币',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: COLOR.hexColor('#eb29c6'),
                ),
              ),
              SizedBox(
                width: 2.w,
              ),
              Text(
                '${productDetail.price}',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w500,
                  color: COLOR.hexColor('#eb29c6'),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 12.w,
          ),
          SizedBox(
            width: double.infinity,
            child: Text(
              productDetail.title ?? '',
              // 'productDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detail',
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white,
                textBaseline: TextBaseline.ideographic,
              ),
              textAlign: TextAlign.left,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(
            height: 10.w,
          ),
          SizedBox(
            width: double.infinity,
            child: Text(
              '${productDetail.buyNum}人已买',
              style: TextStyle(
                fontSize: 12.sp,
                color: const Color.fromRGBO(255, 255, 255, .6),
                textBaseline: TextBaseline.ideographic,
              ),
            ),
          ),
          SizedBox(
            height: 10.w,
          ),
          Container(
            height: 1.w,
            width: double.infinity,
            color: COLOR.hexColor('#eeeeee'),
          ),
          SizedBox(
            height: 16.w,
          ),
          SizedBox(
            width: double.infinity,
            child: Text(
              '产品详情',
              // 'productDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detail',
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white,
                textBaseline: TextBaseline.ideographic,
              ),
              textAlign: TextAlign.left,
            ),
          ),
          SizedBox(
            height: 10.w,
          ),
          SizedBox(
            width: double.infinity,
            child: Text(
              productDetail.detail ?? '',
              // 'productDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detailproductDetail.detail',
              style: TextStyle(
                fontSize: 13.sp,
                color: const Color.fromRGBO(255, 255, 255, .8),
                textBaseline: TextBaseline.ideographic,
              ),
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLikeView(BuildContext context) {
    final productDetail = ref.watch(productDetailViewModelProvider);
    final isLike = productDetail.isLike ?? false;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 22.w,
          height: 22.w,
          child: Image.asset(
            isLike == false
                ? AppImagePath.images_ic_star_0
                : AppImagePath.images_ic_star_1,
          ),
        ),
        SizedBox(
          width: 4.w,
        ),
        const Text('收藏'),
      ],
    );
  }

  Widget _buildLikeAction(BuildContext context) {
    final productDetail = ref.watch(productDetailViewModelProvider);

    return _isLikeUpdateing == false && productDetail.productId != null
        ? GestureDetector(
            onTap: () async {
              await ref
                  .read(productDetailViewModelProvider.notifier)
                  .updateLike();
              // EasyToast.
            },
            child: _buildLikeView(context),
          )
        : _buildLikeView(context);
  }

  Widget _buildServiceAction(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 客服
        kOnLineService();
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 22.w,
            height: 22.w,
            child: Image.asset(AppImagePath.images_ic_service),
          ),
          SizedBox(
            width: 4.w,
          ),
          const Text('客服'),
        ],
      ),
    );
  }

  Widget _buildConfirmPopup() {
    return OrderConfirmView(tag: _dialogTag);
  }

  void _showConfirmPopup() {
    SmartDialog.show(
      builder: (_) => _buildConfirmPopup(),
      alignment: Alignment.bottomCenter,
      tag: _dialogTag,
    );
  }

  Widget buildBuyAction(BuildContext context) {
    return Padding(
      // padding: EdgeInsets.symmetric(horizontal: 12.w),
      padding: EdgeInsets.only(left: 12.w),
      child: GestureDetector(
        onTap: _showConfirmPopup,
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            color: COLOR.hexColor('#eb29c6'),
            borderRadius: BorderRadius.circular(23.w),
          ),
          child: Center(
            child: Text(
              '立即购买',
              style: TextStyle(
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildBottom(BuildContext context) {
    // final productDetail = ref.watch(productDetailViewModelProvider);
    // final isLike = productDetail.isLike ?? false;

    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      height: kIsWeb ? 75.w : 50.w,
      child: Container(
          width: double.infinity,
          height: double.infinity,
          color: COLOR.hexColor('#1c182d'),
          padding: EdgeInsets.only(bottom: kIsWeb ? 34.w : 0),
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
              child: Row(
                children: [
                  Flexible(
                    flex: 1,
                    child: _buildServiceAction(context),
                  ),
                  Flexible(
                    flex: 1,
                    child: _buildLikeAction(context),
                  ),
                  Flexible(
                    flex: 2,
                    child: buildBuyAction(context),
                  ),
                ],
              ))),
    );
  }

  Widget buildSingleChildScrollViewChild(BuildContext content) {
    return Column(
      children: [
        _buildHeader(context),
        const SizedBox(
          height: 8,
        ),
        _buildInfo(context),
        const SizedBox(
          height: 8,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SizedBox(
            width: double.infinity,
            child: Text(
              '相关商品',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white,
                textBaseline: TextBaseline.ideographic,
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: ProductRecommendList(productId: widget.id),
        ),
        SizedBox(
          height: 60.h,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final productDetail = ref.watch(productDetailViewModelProvider);

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromRGBO(17, 14, 31, 1.0),
        body: productDetail.productId != null
            ? Stack(children: [
                SingleChildScrollView(
                  child: buildSingleChildScrollViewChild(context),
                ),
                buildBottom(context),
              ])
            : null,
      ),
    );
  }
}
