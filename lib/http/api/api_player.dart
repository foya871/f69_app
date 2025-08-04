/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 15:50:19
 * @LastEditTime: 2024-09-10 21:49:20
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/http/api/api_player.dart
 */

part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiPlayer on _Api {
  /// 上传观影记录
  Future uploadWatchRc(
      {required int duration,
      ////观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
      required int lookType,
      required int videoId,

      ///进度(视频看到多少秒)
      required int progress}) async {
    try {
      await httpInstance.post(
        url: 'video/addStatisticsTimes',
        body: {
          'videoId': videoId,
          'duration': duration,
          "lookType": lookType,
          "progress": progress
        },
      );
    } catch (_) {}
  }
}
