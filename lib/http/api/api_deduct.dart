part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiDeduct on _Api {
  // 运营配置数据
  Future<DeductTypeModel?> fetchDeductType() async {
    try {
      final resp = await httpInstance.get<DeductTypeModel>(
        url: '/deduct/type',
        complete: DeductTypeModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
