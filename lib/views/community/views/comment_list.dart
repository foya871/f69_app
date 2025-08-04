import 'package:collection/collection.dart';
import 'package:f69_app/components/no_more/no_data.dart';
import 'package:f69_app/components/no_more/no_more.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/advertisements/ad_resp_model.dart';
import 'package:f69_app/model/community/comment_dynamic_model.dart';
import 'package:f69_app/model/community/comment_send_model.dart';
import 'package:f69_app/utils/ad_utils.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/initAdvertisementInfo.dart';
import 'package:f69_app/views/community/views/comment_ad_item.dart';
import 'package:f69_app/views/community/views/comment_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

typedef CommentsType = int;

abstract class CommentTypeEnumValue {
  static const CommentsType topic = 1;
}

class CommentList extends StatefulWidget {
  final Function reply;
  final int gossipId;
  final int? parentId;
  final bool? hasMore;
  final CommentsType? type;

  const CommentList({
    super.key,
    required this.reply,
    required this.gossipId,
    this.parentId,
    this.hasMore = true,
    this.type,
  });

  @override
  State<StatefulWidget> createState() => _CommentList();
}

typedef _AdOrCommentModel = dynamic; //AdvertisementInfos | CommentDynamicModel

class _CommentList extends State<CommentList> {
  final PagingController<int, _AdOrCommentModel> _pagingController =
      PagingController(firstPageKey: 1);
  final _pageSize = 20;

  Future _initListData(int pageKey) async {
    final params = widget.type == CommentTypeEnumValue.topic
        ? {
            'dynamicId': widget.gossipId,
            'parentId': widget.parentId,
          }
        : {
            'gossipId': widget.gossipId,
            'parentId': widget.parentId,
          };

    var comm = <_AdOrCommentModel>[];
    try {
      final resp = await httpInstance.get<CommentDynamicModel>(
        url: widget.type == CommentTypeEnumValue.topic
            ? 'community/dynamic/commentList'
            : '/gossip/commentList',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
          ...params,
        },
        complete: CommentDynamicModel.fromJson,
      );
      comm = List<_AdOrCommentModel>.from(resp);
    } catch (e) {
      //ignore
    }

    final isLastPage = comm.length < _pageSize;

    if (pageKey == 1) {
      final ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.TITLE_CLASS);
      if (ads.isNotEmpty) {
        comm.insertAll(0, ads);
      }
    }
    if (isLastPage) {
      _pagingController.appendLastPage(comm);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(comm, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PagedSliverList(
      pagingController: _pagingController,
      builderDelegate: PagedChildBuilderDelegate<_AdOrCommentModel>(
        noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        },
        noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        },
        itemBuilder: (context, value, index) {
          late Widget child;
          if (value is AdvertisementInfos) {
            child = CommentAdItem(value);
          } else if (value is CommentDynamicModel) {
            child = CommentItem(
              reply: (CommentSendModel v, String nick) {
                widget.reply(v, nick);
              },
              comment: value,
              hasMore: widget.hasMore,
              type: CommentTypeEnumValue.topic,
            );
          } else {
            assert(false, 'Unknown model type: ${value.runtimeType}');
            child = const SizedBox.shrink();
          }
          return child.marginBottom(12.w);
        },
      ),
    );
  }
}
