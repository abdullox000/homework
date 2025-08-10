import 'dart:convert';

class RandomFoxModel {
  final String? image;
  final String? link;

  RandomFoxModel({this.image, this.link});

  factory RandomFoxModel.fromRawJson(String str) =>
      RandomFoxModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RandomFoxModel.fromJson(Map<String, dynamic> json) =>
      RandomFoxModel(image: json["image"], link: json["link"]);

  Map<String, dynamic> toJson() => {"image": image, "link": link};
}

