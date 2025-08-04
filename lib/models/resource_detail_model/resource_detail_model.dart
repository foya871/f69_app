class ResourceDetailModel {
  final bool? blogger;
  final bool? buy;
  final int? classifyId;
  final String? classifyTitle;
  final String? coverImg;
  final String? extractionCode;
  final int? fakeLikes;
  final bool? hasResourceLink;
  final List<String>? images;
  final String? info;
  final String? logo;
  final String? nickName;
  final int? price;
  final int? resourceId;
  final String? resourceLink;
  final String? resourcePassWord;
  final int? resourcesMark;
  final String? title;
  final int? userId;
  final String? checkAt;

  ResourceDetailModel({
    this.blogger,
    this.buy,
    this.classifyId,
    this.classifyTitle,
    this.coverImg,
    this.extractionCode,
    this.fakeLikes,
    this.hasResourceLink,
    this.images,
    this.info,
    this.logo,
    this.nickName,
    this.price,
    this.resourceId,
    this.resourceLink,
    this.resourcePassWord,
    this.resourcesMark,
    this.title,
    this.userId,
    this.checkAt,
  });

  factory ResourceDetailModel.fromJson(Map<String, dynamic> json) {
    return ResourceDetailModel(
      blogger: json['blogger'] as bool?,
      buy: json['buy'] as bool?,
      classifyId: json['classifyId'] as int?,
      classifyTitle: json['classifyTitle'] as String?,
      coverImg: json['coverImg'] as String?,
      extractionCode: json['extractionCode'] as String?,
      fakeLikes: json['fakeLikes'] as int?,
      hasResourceLink: json['hasResourceLink'] as bool?,
      images: (json['images'] as List<dynamic>?)?.cast<String>(),
      info: json['info'] as String?,
      logo: json['logo'] as String?,
      nickName: json['nickName'] as String?,
      price: json['price'] as int?,
      resourceId: json['resourceId'] as int?,
      resourceLink: json['resourceLink'] as String?,
      resourcePassWord: json['resourcePassWord'] as String?,
      resourcesMark: json['resourcesMark'] as int?,
      title: json['title'] as String?,
      userId: json['userId'] as int?,
      checkAt: json['checkAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'blogger': blogger,
      'buy': buy,
      'classifyId': classifyId,
      'classifyTitle': classifyTitle,
      'coverImg': coverImg,
      'extractionCode': extractionCode,
      'fakeLikes': fakeLikes,
      'hasResourceLink': hasResourceLink,
      'images': images,
      'info': info,
      'logo': logo,
      'nickName': nickName,
      'price': price,
      'resourceId': resourceId,
      'resourceLink': resourceLink,
      'resourcePassWord': resourcePassWord,
      'resourcesMark': resourcesMark,
      'title': title,
      'userId': userId,
      'checkAt': checkAt,
    };
  }
}
