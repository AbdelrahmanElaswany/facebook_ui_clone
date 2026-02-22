
import 'package:equatable/equatable.dart';

class TopBarItemEntity {

  final String name;
  final int index;
  final String imageChecked;
  final String imageUnChecked;
  bool  isChecked;

  TopBarItemEntity({required this.name,required this.index, required this.imageChecked,
    required this.imageUnChecked,required this.isChecked});


}