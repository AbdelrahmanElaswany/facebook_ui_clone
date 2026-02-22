import 'package:facebook_ui_clone/features/home/domain/entities/post_emojis_entity.dart';

class PostEmojis extends PostEmojisEntity
{
  const PostEmojis({required super.name, required super.count});

  factory PostEmojis.fromJson(Map<String, dynamic> json) =>
      PostEmojis(name: json['name'], count: json['count']);
}