
import 'package:equatable/equatable.dart';

class StoryEntity extends Equatable{

  final String name;
  final String profilePicture;
  final String image;
  final bool isMe;
  final bool hasCreateButton;

  const StoryEntity({required this.name,required this.profilePicture, required this.image, required this.isMe,required this.hasCreateButton});

  @override
  List<Object?> get props => [name,profilePicture,image,isMe,hasCreateButton];

}