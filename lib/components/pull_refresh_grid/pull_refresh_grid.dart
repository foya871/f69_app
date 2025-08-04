import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../utils/logger.dart';

class PullRefreshGridView extends ConsumerStatefulWidget {
  // final AutoDisposeNotifierProvider parasmNotifier;

  /// 模块item
  final Widget Function(int index) renderItem;

  final Future<List> Function(bool isRefresh) reuqest;

  /// 列数
  final int crossAxisCount;

  /// 列间距
  final double crossAxisSpacing;

  /// 行间距
  final double mainAxisSpacing;

  /// 下拉刷新偏移量
  final int offset;

  final int itemCount;

  final int pageSize;

  final int page;

  const PullRefreshGridView({
    super.key,
    required this.renderItem,
    required this.itemCount,
    required this.reuqest,
    // required this.parasmNotifier,
    this.crossAxisCount = 2,
    this.crossAxisSpacing = 4.0,
    this.mainAxisSpacing = 4.0,
    this.offset = 100,
    this.pageSize = 10,
    this.page = 1,
  });

  @override
  ConsumerState<PullRefreshGridView> createState() =>
      _PullRefreshGridViewState();
}

class _PullRefreshGridViewState extends ConsumerState<PullRefreshGridView> {
  /// 是否正在请求数据中
  bool _isLoading = false;

  /// 是否正在请求数据中
  bool _isLoadMoreIng = false;

  bool get isFetching => _isLoading || _isLoadMoreIng;

  bool get noMore {
    return widget.pageSize * widget.page > widget.itemCount;
  }

  //滑动监听
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    _scrollController.addListener(_scrollControllerListener);

    /// 正常页面 添加滑动监听
    super.initState();
    // final primaryScrollController = PrimaryScrollController.of(context);
    // logger.d('primaryScrollController: $primaryScrollController');
    // _scrollController = primaryScrollController;
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollControllerListener);
    super.dispose();
  }

  void _scrollControllerListener() {
    logger.d('position: ${_scrollController.position.pixels}');
    logger.d('maxScrollExtent: ${_scrollController.position.maxScrollExtent}');

    /// 如果下拉的当前位置到scroll的最下面
    // if (_scrollController.position.pixels <
    //     _scrollController.position.maxScrollExtent - widget.offset) return;
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _handleLoadMore();
    }
  }

  Future<List> make(bool isRefresh) async {
    return widget.reuqest(isRefresh);
  }

  /// grid view  触底 ，触发加载更多
  Future _handleLoadMore() async {
    logger.d('noMore: $noMore');
    logger.d('isFetching: $isFetching');
    if (noMore || isFetching) return;
    setState(() {
      _isLoadMoreIng = true;
    });
    await make(false);
    setState(() {
      _isLoadMoreIng = false;
    });
  }

  /// 下拉加载的事件，清空之前list内容，取前X个
  /// 其实就是列表重置
  Future<void> _handleRefresh() async {
    if (isFetching) return;

    setState(() {
      _isLoading = true;
    });

    await make(true);

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: RefreshIndicator(
              onRefresh: _handleRefresh,
              color: Theme.of(context).primaryColor, //指示器颜色
              child: _buildGridWidget()),
        ),
        Offstage(
            offstage: widget.itemCount == 0, child: _buildProgressIndicator())
      ],
    );
  }

  /// Grid Widget
  Widget _buildGridWidget() {
    // int itemCount =
    //     widget.itemCount == 0 ? widget.itemCount : widget.itemCount + 1;
    int itemCount = widget.itemCount;

    /// 瀑布流 高度自适应
    return MasonryGridView.builder(
      gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: widget.crossAxisCount,
      ),
      padding: const EdgeInsets.all(0),
      mainAxisSpacing: widget.mainAxisSpacing,
      crossAxisSpacing: widget.crossAxisSpacing,
      controller: _scrollController,
      // primary: true,
      itemCount: itemCount,
      shrinkWrap: true,
      // physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        // if (index == itemCount - 1) {
        //   return LayoutBuilder(
        //     builder: (BuildContext context, BoxConstraints constraints) {
        //       return SizedBox(
        //         width: constraints.maxWidth,
        //         child: _buildProgressIndicator(),
        //       );
        //     },
        //   );
        // }
        return widget.renderItem(index);
      },
    );
  }

  Widget _buildProgressIndicatorHasMore() {
    return const Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          SpinKitFadingCircle(
            // color: Theme.of(context).primaryColor,
            color: Colors.white,
            size: 16,
          ),
          Padding(
              padding: EdgeInsets.only(left: 10.0, top: 10.0, bottom: 10.0),
              child: Text("加载更多..",
                  style: TextStyle(color: Colors.white, fontSize: 15.0)))
        ],
      ),
    );
  }

  Widget _buildProgressIndicatorNoMore() {
    return Container(
      padding: const EdgeInsets.all(15),
      child: const Center(
        child: Text("-", style: TextStyle(color: Colors.white, fontSize: 15.0)),
      ),
    );
  }

  ///上拉加载更多 indicator Widget
  Widget? _buildProgressIndicator() {
    logger.d('noMore: $noMore');
    // return noMore
    //     ? _buildProgressIndicatorNoMore()
    //     : _buildProgressIndicatorHasMore();
    if (noMore) {
      return _buildProgressIndicatorNoMore();
    }
    return isFetching ? _buildProgressIndicatorHasMore() : null;
  }
}
