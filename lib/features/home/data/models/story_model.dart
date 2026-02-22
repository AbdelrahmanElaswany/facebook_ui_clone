import 'package:facebook_ui_clone/features/home/domain/entities/story_entity.dart';

class StoryModel extends StoryEntity
{
  const StoryModel({
    required super.name,required super.profilePicture, required super.image,
    required super.isMe, required super.hasCreateButton});

    factory StoryModel.fromJson(Map<String, dynamic> json) =>
        StoryModel(
            name: json['name'],
            profilePicture: json['profile_picture'],
            image: json['image'],
            isMe: json['is_me'],
            hasCreateButton: json['has_create_button']
        );
}