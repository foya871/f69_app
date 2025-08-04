import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../components/no_more/no_data.dart';
import '../../../../../components/no_more/no_more.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../http/api/api.dart';
import '../../../../../model/advertisements/ad_resp_model.dart';
import '../../../../../model/comment/comment_model.dart';
import '../../../../../utils/consts.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';
import '../../../../../utils/initAdvertisementInfo.dart';
import '../../../../community/views/comment_ad_item.dart';
import '../../../../player/views/av_player_loading.dart';
import 'short_comment_fake_input.dart';
import 'short_comment_parent_widget.dart';

class ShortCommentList extends StatefulWidget {
  final int videoId;

  const ShortCommentList(this.videoId, {super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

typedef _AdOrCommentModel = dynamic; //AdvertisementInfos | CommentModel

class _State extends SafeState<ShortCommentList> {
  static const int pageSize = 60;
  late final PagingController<int, _AdOrCommentModel> _pagingController;

  @override
  void initState() {
    _pagingController = PagingController(firstPageKey: Consts.pageFirst);
    _pagingController.addPageRequestListener(_fetchComments);
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  void _onSendSuccess(CommentModel fake) {
    setState(() {
      _pagingController.itemList?.add(fake);
    });
  }

  void _fetchComments(int page) async {
    final resp = await Api.getVideoComment(
      videoId: widget.videoId,
      page: page,
      pageSize: pageSize,
    );

    if (resp == null) {
      _pagingController.error = '';
    } else {
      final models = List<_AdOrCommentModel>.from(resp);
      if (page == Consts.pageFirst) {
        final ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.TITLE_CLASS);
        if (ads.isNotEmpty) {
          models.insertAll(0, ads);
        }
      }
      if (resp.length < pageSize) {
        _pagingController.appendLastPage(models);
      } else {
        _pagingController.appendPage(models, page + 1);
      }
    }
  }

  Widget _buildComments() => PagedListView<int, _AdOrCommentModel>(
        pagingController: _pagingController,
        padding: EdgeInsets.zero,
        builderDelegate: PagedChildBuilderDelegate<_AdOrCommentModel>(
          noMoreItemsIndicatorBuilder: (_) => const NoMore(),
          noItemsFoundIndicatorBuilder: (_) => const NoData(),
          firstPageProgressIndicatorBuilder: (_) => const AvPlayerLoading(),
          firstPageErrorIndicatorBuilder: (_) => Container(),
          newPageErrorIndicatorBuilder: (_) => Container(),
          itemBuilder: (context, item, index) {
            Widget child;
            if (item is AdvertisementInfos) {
              child = CommentAdItem(item).baseMarginHorizontal;
            } else if (item is CommentModel) {
              child = ShortCommentParentWidget(item);
            } else {
              assert(false, 'Unexpected item type: ${item.runtimeType}');
              child = const SizedBox.shrink();
            }
            return child.marginBottom(15.w);
          },
        ),
      );

  @override
  Widget build(BuildContext context) => Stack(
        fit: StackFit.expand,
        children: [
          _buildComments().marginBottom(ScreenUtil().bottomBarHeight + 40.w),
          Positioned.fill(
            child: ShortCommentFakeInput(
              widget.videoId,
              onSendSuccess: _onSendSuccess,
            ).bottomCenter,
          ),
        ],
      );
}
