
// ignore_for_file: avoid_types_as_parameter_names


import 'package:flutter_bloc/flutter_bloc.dart';

 class LikeCubit extends Cubit<bool> {
  LikeCubit() : super(false); // false → القلب فارغ

  void toggle() => emit(!state); // تبديل الحالة
}