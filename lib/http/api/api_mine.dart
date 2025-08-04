part of 'api.dart';

extension ApiMine on _Api {
  Future<List<RecordModel>?> getVipRecordList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<RecordModel>(
        url: 'tran/view/list',
        queryMap: {
          'tranType': 2,
          'page': page,
          'pageSize': pageSize,
        },
        complete: RecordModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<RecordModel>?> getGoldRecordList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<RecordModel>(
        url: 'tran/view/list',
        queryMap: {
          'tranType': 3,
          'page': page,
          'pageSize': pageSize,
        },
        complete: RecordModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户推广记录
  Future<List<ShareRecordModel>?> getShareRecordList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ShareRecordModel>(
        url: 'user/getUserProcess',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ShareRecordModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户收藏视频
  Future<List<VideoBaseModel>?> getUserFavoritesList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/userFavorites',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户收藏资源
  Future<List<ResourceModel>?> getUserFavoritesResourceList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ResourceModel>(
        url: 'resource/userLikeList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ResourceModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户观看视频
  Future<List<VideoBaseModel>?> getBrowseRecord({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/getBrowseRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户购买视频
  Future<List<VideoBaseModel>?> getUserPurVideo({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/userPurVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //清理用户观看/收藏/购买/下载记录
  Future<bool> clearUserRecord({
    required int type,
    required List<int> videoIds,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'video/clearUserRecord',
        body: {
          'type': type, //清理类型:1-观看2-收藏3-购买4-下载
          'videoIds': videoIds,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //删除资源
  Future<bool> clearUserResource({
    required List<int> resourceIds,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'resource/delLike',
        body: {
          'resourceIds': resourceIds,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //获取分享链接
  Future<ShareRespModel?> getShareLink() async {
    final resp = await httpInstance.get<ShareRespModel>(
      url: 'user/shared/link',
      complete: ShareRespModel.fromJson,
    );
    return resp;
  }

  //在线客服
  Future<ServiceModel?> fetchOnLineService() async {
    try {
      final resp = await httpInstance.get<ServiceModel>(
        url: 'news/customer/sign',
        complete: ServiceModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  //获取支付链接
  Future<PayLinkModel?> getRechargeUrl(RechargeRequestModel req) async {
    try {
      final resp = await httpInstance.post<PayLinkModel>(
        url: 'rech/sumbit',
        body: req.toJson(),
        complete: PayLinkModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 获取支付链接 authored by dzw
  Future<BaseRespModel> buyToFetchResult(RechargeRequestModel req) {
    return ApiCode.warp(
      httpInstance.post(
        url: 'rech/sumbit',
        body: req.toJson(),
      ),
    );
  }

  //发布的帖子列表
  Future<List<CommunityModel>?> getPersonDynamicList({
    required int userId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/person/list',
        queryMap: {
          'userId': userId == 0 ? null : userId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //购买的帖子列表
  Future<List<CommunityModel>?> getPurchasesDynamicList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/user/purList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //购买的游戏列表
  Future<List<GameCellModel>?> getPurchasesGameList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<GameCellModel>(
        url: 'adultgame/getBuyGameRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: GameCellModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //购买的商品列表
  Future<List<ProductCellModel>?> getPurchasesProductList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ProductCellModel>(
        url: 'product/buyRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ProductCellModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
