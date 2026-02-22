
import 'package:equatable/equatable.dart';

class ReelEntity extends Equatable{
  final String name;
  final String image;

  const ReelEntity({required this.name, required this.image});

  @override
  List<Object?> get props => [name,image];
}