
import 'package:equatable/equatable.dart';
import 'package:facebook_ui_clone/features/home/data/models/post_emoji_model.dart';

class PostEntity extends Equatable
{
  final String name;
  final String image;
  final String profilePicture;
  final String post;
  final String date;
  final String memoriesDate;
  final String privacy;
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final int memoriesYears;
  final bool isMe;
  final bool isMemory;
  final bool hasImage;
  final bool isPost;
  final bool thenNowMemory;
  final List<PostEmojis> emojis;

  const PostEntity({required this.name,required this.profilePicture, required this.image, required this.post,
    required this.date,required this.privacy,required this.memoriesDate,required this.memoriesYears,
    required this.likeCount,required this.commentCount,required this.shareCount,
    required this.isMe,required this.hasImage,required this.isPost,
    required this.isMemory, required this.thenNowMemory, required this.emojis
  });

  @override
  List<Object?> get props => [ name,image,profilePicture,post,date,privacy,memoriesDate,memoriesYears,
    likeCount,commentCount,shareCount,isMe,hasImage,isPost,isMemory,thenNowMemory,emojis];

}
