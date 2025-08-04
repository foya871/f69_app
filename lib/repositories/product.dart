import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/models/product_cell_model/product_cell_model.dart';
import 'package:f69_app/models/product_detail_model/product_detail.dart';
import 'package:f69_app/models/product_order_cell_model/product_order_cell_model.dart';

// 大分类 写死 排序为:

// 资源下载 成人游戏 原味内衣

// 资源下载和成人游戏按照现有设计图做

// 有小标题分类

// 原味内衣 去掉分类

abstract class ProductsRepository {
  /// 商品列表
  Future<List<ProductCellModel>> fetchProductList({
    required int page,
    String? title,
  });

  /// 商品浏览列表
  Future<List<ProductCellModel>> fetchProductBrowseList(
      {int? page = 1, int? pageSize = 10});

  /// 商品喜欢列表
  Future<List<ProductCellModel>> fetchProductLikeList(
      {int? page = 1, int? pageSize = 10});

  /// 商品购买列表
  Future<List<ProductOrderCellModel>> fetchPorductOrders(
      {Map<String, dynamic>? params});

  Future<void> fetchArrived({Map<String, dynamic>? params});

  /// 商品推荐列表
  Future<List<ProductCellModel>> fetchProductRecommendList({int? productId});

  /// 商品搜索推荐词
  Future<List<String>> fetchProductSearchRecemmendNams();

  /// 商品详情
  Future<ProductDetailModel> fetchProductDetail(

      /// 商品ID
      int id);

  /// 商品喜欢/取消喜欢
  Future<void> fetchProductLike(
    /// 商品ID
    int productId,

    /// 是否喜欢
    bool isLike,
  );

  /// 签收商品
  Future<void> fetchProductArrived(
    /// 订单号
    String tradeNo,
  );

  /// 购买商品
  Future<void> fetchProductBuy({
    /// 地址
    required String address,

    /// 联系方式
    required String contactDetails,

    /// 详细地址
    required String detailAddress,

    /// 商品数量
    required int goodsNum,

    /// 商品名称
    required String name,

    /// 商品ID
    required int productId,
  });
}

class ProductsRepositoryImpl implements ProductsRepository {
  @override
  Future<ProductDetailModel> fetchProductDetail(int id) async {
    ProductDetailModel detail = await httpInstance.get(
        url: 'product/dtl',
        queryMap: {
          'id': id,
        },
        complete: ProductDetailModel.fromJson);
    return detail;
  }

  @override
  Future<List<ProductOrderCellModel>> fetchPorductOrders(
      {Map<String, dynamic>? params}) async {
    List<ProductOrderCellModel> result = await httpInstance.get(
        url: 'product/buyRecord',
        queryMap: params ?? {},
        complete: ProductOrderCellModel.fromJson);
    return result;
  }

  @override
  Future<void> fetchProductLike(int productId, bool isLike) async {
    await httpInstance.post(url: 'product/like/submit', body: {
      'productId': productId,
      'isLike': isLike,
    });
  }

  @override
  Future<List<ProductCellModel>> fetchProductLikeList(
      {int? page = 1, int? pageSize = 10}) async {
    List<ProductCellModel> result = await httpInstance.get(
        url: 'product/like/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ProductCellModel.fromJson);
    return result;
  }

  @override
  Future<List<ProductCellModel>> fetchProductList(
      {required int page, String? title}) async {
    Map<String, dynamic> params = {
      'page': page,
      'pageSize': 10,
    };

    if (title != null) {
      params['title'] = title;
    }

    List<ProductCellModel> result = await httpInstance.get(
        url: 'product/list',
        queryMap: params,
        complete: ProductCellModel.fromJson);
    return result;
  }

  @override
  Future<List<ProductCellModel>> fetchProductRecommendList(
      {int? productId}) async {
    List<ProductCellModel> result = await httpInstance.get(
        url: 'product/getRec',
        queryMap: {
          'productId': productId,
        },
        complete: ProductCellModel.fromJson);
    return result;
  }

  @override
  Future<void> fetchProductArrived(String tradeNo) async {
    await httpInstance.post(url: 'product/arrived', body: {
      'tradeNo': tradeNo,
    });
  }

  @override
  Future<void> fetchProductBuy(
      {required String address,
      required String contactDetails,
      required String detailAddress,
      required int goodsNum,
      required String name,
      required int productId}) async {
    await httpInstance.post(url: 'product/buy', body: {
      'address': address,
      'contactDetails': contactDetails,
      'detailAddress': detailAddress,
      'goodsNum': goodsNum,
      'name': name,
      'productId': productId,
    });
  }

  @override
  Future<List<ProductCellModel>> fetchProductBrowseList(
      {int? page = 1, int? pageSize = 10}) async {
    List<ProductCellModel> result = await httpInstance.get(
        url: 'product/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ProductCellModel.fromJson);
    return result;
  }

  @override
  Future<List<String>> fetchProductSearchRecemmendNams() async {
    List<Map<String, dynamic>> result = await httpInstance.get(
        url: 'product/getSearchRec', complete: (data) => data);
    return result.map((e) => e['title'] as String).toList();
  }

  @override
  Future<void> fetchArrived({Map<String, dynamic>? params}) async {
    await httpInstance.post(url: 'product/arrivedGoods', body: params);
  }
}
