
import 'package:facebook_ui_clone/features/home/data/models/post_emoji_model.dart';
import 'package:facebook_ui_clone/features/home/domain/entities/post_entity.dart';

class PostModel extends PostEntity
{
  const PostModel({
    required super.name, required super.image,required super.profilePicture, required super.post, required super.date,
    required super.privacy, required super.memoriesDate, required super.memoriesYears, required super.likeCount,
    required super.commentCount, required super.shareCount, required super.isMe, required super.hasImage,
    required super.isPost, required super.isMemory, required super.thenNowMemory,required super.emojis});

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      PostModel(
          name: json['name'].toString(),
          profilePicture: json['profile_picture']??"",
          image: json['image']??"",
          post: json['post'].toString(),
          date: json['date'].toString(),
          memoriesDate: json['memories_date'].toString(),
          memoriesYears: json['memories_years'],
          privacy: json['privacy'],
          likeCount: json['like_count'],
          commentCount: json['comment_count'],
          shareCount: json['share_count'],
          isMe: json['is_me'],
          hasImage: json['has_image'],
          isPost: json['is_post'],
          isMemory: json['is_memories'],
          thenNowMemory: json['then_now_memory'],
          emojis: List<PostEmojis>.from(json['emojis'].map((emoji) => PostEmojis.fromJson(emoji))),
      );
}










