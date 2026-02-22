
import 'package:equatable/equatable.dart';

class PostEmojisEntity extends Equatable{

  final String name;
  final int count;

  const PostEmojisEntity({required this.name,required this.count});

  @override
  List<Object?> get props => [name,count];

}