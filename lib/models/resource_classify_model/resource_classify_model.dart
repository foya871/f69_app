class ResourceClassifyModel {
  final bool? blogger;
  final int? classifyId;
  final String? classifyTitle;
  final String? coverImg;
  final DateTime? createdAt;
  final String? extractionCode;
  final int? fakeLikes;
  final bool? hasResourceLink;
  final List<String>? images;
  final String? info;
  final bool? isLike;
  final bool? isUnlock;
  final String? logo;
  final String? nickName;
  final int? price;
  final int? resourceId;
  final String? resourceLink;
  final String? resourcePassWord;
  final int? resourcesMark;
  final String? title;
  final int? userId;

  ResourceClassifyModel({
    this.blogger,
    this.classifyId,
    this.classifyTitle,
    this.coverImg,
    this.createdAt,
    this.extractionCode,
    this.fakeLikes,
    this.hasResourceLink,
    this.images,
    this.info,
    this.isLike,
    this.isUnlock,
    this.logo,
    this.nickName,
    this.price,
    this.resourceId,
    this.resourceLink,
    this.resourcePassWord,
    this.resourcesMark,
    this.title,
    this.userId,
  });

  factory ResourceClassifyModel.fromJson(Map<String, dynamic> json) {
    return ResourceClassifyModel(
      blogger: json['blogger'] as bool?,
      classifyId: json['classifyId'] as int?,
      classifyTitle: json['classifyTitle'] as String?,
      coverImg: json['coverImg'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
      extractionCode: json['extractionCode'] as String?,
      fakeLikes: json['fakeLikes'] as int?,
      hasResourceLink: json['hasResourceLink'] as bool?,
      images: (json['images'] as List<dynamic>?)?.cast<String>(),
      info: json['info'] as String?,
      isLike: json['isLike'] as bool?,
      isUnlock: json['isUnlock'] as bool?,
      logo: json['logo'] as String?,
      nickName: json['nickName'] as String?,
      price: json['price'] as int?,
      resourceId: json['resourceId'] as int?,
      resourceLink: json['resourceLink'] as String?,
      resourcePassWord: json['resourcePassWord'] as String?,
      resourcesMark: json['resourcesMark'] as int?,
      title: json['title'] as String?,
      userId: json['userId'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'blogger': blogger,
      'classifyId': classifyId,
      'classifyTitle': classifyTitle,
      'coverImg': coverImg,
      'createdAt': createdAt?.toIso8601String(),
      'extractionCode': extractionCode,
      'fakeLikes': fakeLikes,
      'hasResourceLink': hasResourceLink,
      'images': images,
      'info': info,
      'isLike': isLike,
      'isUnlock': isUnlock,
      'logo': logo,
      'nickName': nickName,
      'price': price,
      'resourceId': resourceId,
      'resourceLink': resourceLink,
      'resourcePassWord': resourcePassWord,
      'resourcesMark': resourcesMark,
      'title': title,
      'userId': userId,
    };
  }
}
