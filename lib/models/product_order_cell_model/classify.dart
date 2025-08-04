class Classify {
  final int? id;
  final String? title;

  Classify({
    this.id,
    this.title,
  });

  factory Classify.fromJson(Map<String, dynamic> json) {
    return Classify(
      id: json['id'] as int?,
      title: json['title'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
    };
  }
}
