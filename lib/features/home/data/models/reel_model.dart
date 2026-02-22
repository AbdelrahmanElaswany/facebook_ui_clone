
import 'package:facebook_ui_clone/features/home/domain/entities/reel_entity.dart';

class ReelModel extends ReelEntity
{
  final bool isReel;
  const ReelModel({required super.name, required super.image,required this.isReel});

  factory ReelModel.fromJson(Map<String, dynamic> json) =>
      ReelModel(name: json['name'], image: json['image'], isReel: json['is_reel']);
}