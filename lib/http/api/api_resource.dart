part of 'api.dart';

extension ApiResource on _Api {
  Future<bool?> addVideo(
      {required String checkSum,
      required List<String> coverImg,
      required String id,
      int? price,
      int? size,
      required int playTime,
      required List<String> tagTitles,
      required String title,
      required String videoUrl}) async {
    try {
      await httpInstance.post(url: "video/addVideo", body: {
        "checkSum": checkSum,
        "coverImg": coverImg,
        "id": id,
        "playTime": playTime,
        "price": price,
        "size": size,
        "tagTitles": tagTitles,
        "title": title,
        "videoUrl": videoUrl,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> resourceRelease({
    required ResourceReleaseModel bean,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "community/dynamic/release",
        body: bean.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<ResourceTopicModel>?> getResourceTopicItems() async {
    try {
      final resp = await httpInstance.get<ResourceTopicModel>(
        url: 'topic/postGetTopic',
        complete: ResourceTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
