class ApodModel {
  final String? date;
  final String? explanation;
  final String? hdurl;
  final String? mediaType;
  final String? title;
  final String? url;

  ApodModel({
    this.date,
    this.explanation,
    this.hdurl,
    this.mediaType,
    this.title,
    this.url,
  });

  factory ApodModel.fromJson(Map<String, dynamic> json) {
    return ApodModel(
      date: json['date'],
      explanation: json['explanation'],
      hdurl: json['hdurl'],
      mediaType: json['media_type'],
      title: json['title'],
      url: json['url'],
    );
  }
}
