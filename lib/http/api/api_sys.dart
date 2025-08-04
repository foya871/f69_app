part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiSys on _Api {
  // 商务合作
  Future<SysBussinessModel?> fetchSysBusinessGroup() async {
    try {
      final resp = await httpInstance.get(
        url: '/sys/business/group',
        complete: SysBussinessModel.fromJson,
      );
      return resp; //
    } catch (e) {
      return null;
    }
  }

  Future<String> getNewCustomerService(String domain, String deviceId) async {
    try {
      final response = await httpInstance.get(
        url: '${domain}news/customer/sign/tourists',
        queryMap: {
          'deviceId': deviceId,
        },
        complete: ServiceModel.fromJson,
      );
      if (response != null) {
        ServiceModel serviceModel = response;
        return serviceModel.signUrl ?? "";
      }
      return "";
    } catch (e) {
      return "";
    }
  }

  ///检查更新
  Future<AppUpdateModel?> checkVersion() async {
    try {
      final updates = await httpInstance.get<AppUpdateModel>(
          url: 'sys/version/update', complete: AppUpdateModel.fromJson);
      if (updates is AppUpdateModel && updates.hasNewVersion == true) {
        return updates;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  ///获取AI链接
  Future<String?> fetchAILink({CancelToken? cancelToken}) async {
    try {
      final resp = await httpInstance.get(
        url: "aiboxNew/getJumpLink",
        token: cancelToken,
      );
      if (resp case {'data': String url}) {
        await Get.find<StorageService>().updateAiLink(url);
        return url;
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}
