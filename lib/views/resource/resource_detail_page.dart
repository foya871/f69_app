import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/modules/resource_download_link_copy/resource_download_link_copy.dart';
import 'package:f69_app/modules/resource_order_confirm/resource_order_confirm.dart';
import 'package:f69_app/providers/resource/detail/detail.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/utils.dart';
import 'package:f69_app/views/resource_feed/resource_feed.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

class ResourceDetailViewPage extends ConsumerStatefulWidget {
  const ResourceDetailViewPage({super.key, required this.id});

  final int id;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ResourceDetailViewState();
}

class _ResourceDetailViewState extends ConsumerState<ResourceDetailViewPage> {
  final String _orderConfirmDialogTag = 'resource_detail_order_confirm_dialog';

  final String _copyLinkDialogTag = 'resource_detail_copy_link_dialog';

  @override
  void initState() {
    super.initState();
    ref.read(resourceDetailViewModelProvider.notifier).init(widget.id);
  }

  Widget _buildAuthor(BuildContext context) {
    final model = ref.watch(resourceDetailViewModelProvider);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            // Navigator.push(
            //     context,
            //     MaterialPageRoute(
            //         builder: (context) =>
            //             ProductDetilViewPage(id: product.productId!)));
          },
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100.w),
                child: ImageView(
                  src: model.logo ?? '',
                  width: 27.w,
                  height: 27.w,
                ),
              ),
              SizedBox(
                width: 5.w,
              ),
              Text(
                model.nickName ?? '',
                style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white),
              ),
            ],
          ),
        ),
        Text(
          '${Utils.dateFmt(model.checkAt ?? '')}发布',
          // '日期没带过来,todo',
          style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              color: const Color.fromRGBO(255, 255, 255, .6)),
        )
      ],
    );
  }

  Widget _buildTextInfos() {
    final model = ref.watch(resourceDetailViewModelProvider);
    return SizedBox(
      width: double.infinity,
      child: Text(model.info ?? '',
          textAlign: TextAlign.left,
          style: TextStyle(
            fontSize: 14.sp,
            color: const Color.fromRGBO(255, 255, 255, .8),
          )),
    );
  }

  Widget _buildPictureItem(String src) {
    return Padding(
      padding: EdgeInsets.only(top: 10.w),
      child: ImageView(src: src),
    );
  }

  Widget _buildPictures(BuildContext context) {
    final images = ref.watch(resourceDetailViewModelProvider).images;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.w),
      child: Column(
        children: images?.map((src) => _buildPictureItem(src)).toList() ?? [],
      ),
    );
  }

  Widget _buildLinkCopyButton(BuildContext context) {
    final vm = ref.watch(resourceDetailViewModelProvider);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
      color: COLOR.hexColor('#1c182d'),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(28.5.w)),
        child: GestureDetector(
          onTap: () {
            SmartDialog.show(
              builder: (_) => ResourceDownloadLinkCopyView(
                  link: vm.resourceLink ?? '', tag: _copyLinkDialogTag),
              alignment: Alignment.center,
              tag: _copyLinkDialogTag,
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

  Widget _buildJump2Feed(BuildContext context) {
    final model = ref.watch(resourceDetailViewModelProvider);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
      color: COLOR.hexColor('#1c182d'),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(28.5.w)),
        child: GestureDetector(
          onTap: () {
            /// to do
            /// 跳转反馈页面 model.resourceId 必传
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ResourceFeedViewPage(
                        resourceId: model.resourceId ?? 0)));
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
            color: COLOR.hexColor('#eb29c6'),
            child: Center(
              child: Text('资源反馈',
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
    final model = ref.watch(resourceDetailViewModelProvider);

    return Row(
      children: [
        Expanded(child: _buildJump2Feed(context)),
        // SizedBox(
        //   width: 10.w,
        // ),
        Expanded(child: _buildLinkCopyButton(context))
      ],
    );
  }

  Widget _buildConfirmPopup() {
    return ResourceOrderConfirmView(tag: _orderConfirmDialogTag);
  }

  void _showConfirmPopup() {
    SmartDialog.show(
      builder: (_) => _buildConfirmPopup(),
      alignment: Alignment.bottomCenter,
      tag: _orderConfirmDialogTag,
    );
  }

  Widget _buildBuyButton(BuildContext context) {
    final model = ref.watch(resourceDetailViewModelProvider);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
      color: COLOR.hexColor('#1c182d'),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(28.5.w)),
        child: GestureDetector(
          onTap: () {
            _showConfirmPopup();
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
            color: COLOR.hexColor('#eb29c6'),
            child: Center(
              child: Text('${model.price}金币解锁资源',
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
    final model = ref.watch(resourceDetailViewModelProvider);
    return Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: model.buy != true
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

  @override
  Widget build(BuildContext context) {
    final model = ref.watch(resourceDetailViewModelProvider);
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromRGBO(17, 14, 31, 1.0),
        appBar: AppBar(
          title: Text(model.title ?? '',
              style: const TextStyle(color: Colors.white)),
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
                child: Column(
                  children: [
                    Text(
                      model.title ?? '',
                      textAlign: TextAlign.left,
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                    SizedBox(
                      height: 10.w,
                    ),
                    _buildAuthor(context),
                    SizedBox(
                      height: 10.w,
                    ),
                    _buildTextInfos(),
                    SizedBox(
                      height: 10.w,
                    ),
                    _buildPictures(context),
                    SizedBox(
                      height: 60.w,
                    ),
                  ],
                ),
              ),
            ),
            _buildBottom(context),
          ],
        ),
      ),
    );
  }
}
