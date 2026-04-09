import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:news_app/features/data/models/source/source_model.dart';

part 'news_response_model.freezed.dart';
part 'news_response_model.g.dart';

@freezed
abstract class NewsResponseModel with _$NewsResponseModel {
  const factory NewsResponseModel({
    required String status,
    required int totalResults,
    required List<NewsModel> articles,
  }) = _NewsResponseModel;

  factory NewsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NewsResponseModelFromJson(json);
}

@freezed
abstract class NewsModel with _$NewsModel {
  const factory NewsModel({
    SourceModel? source,
    String? author,
    String? title,
    String? description,
    String? url,
    @JsonKey(name: 'urlToImage') String? urlToImage,
    @JsonKey(name: 'publishedAt') String? publishedAt,
    String? content,
  }) = _NewsModel;

  factory NewsModel.fromJson(Map<String, dynamic> json) =>
      _$NewsModelFromJson(json);
}
