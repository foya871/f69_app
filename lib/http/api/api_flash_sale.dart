part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiFlashSale on _Api {
  // 秒杀场次列表、
  // 没有翻页
  Future<List<FlashSaleSessionModel>?> fetchFlashSaleSessionList() async {
    try {
      final resp = await httpInstance.get(
        url: '/flashSale/sessionList',
        complete: FlashSaleSessionModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 秒杀商品详情
  Future<FlashSaleGoodsInfoModel?> fetchFlashSaleGoodsInfo(int goodsId) async {
    try {
      final resp = await httpInstance.get(
        url: '/flashSale/goodsDetail',
        queryMap: {'goodsId': goodsId},
        complete: FlashSaleGoodsInfoModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 购买
  Future<BaseRespModel> buyFlashSaleGoods(int goodsId,
      [ApiCodeHandlers? handlers]) {
    return ApiCode.warp(
      httpInstance.post(
        url: '/flashSale/buy',
        body: {'goodsId': goodsId},
      ),
    );
  }
}
