import 'package:flutter/material.dart';

/// Use [EdgeInsetsDirectional] and [AlignmentDirectional] in UI
/// so layout flips correctly for RTL (Arabic).
class RtlUtils {
  RtlUtils._();

  static EdgeInsetsDirectional paddingHorizontal(double value) =>
      EdgeInsetsDirectional.symmetric(horizontal: value);

  static EdgeInsetsDirectional paddingAll(double value) =>
      EdgeInsetsDirectional.all(value);

  static AlignmentGeometry get start => AlignmentDirectional.centerStart;
  static AlignmentGeometry get end => AlignmentDirectional.centerEnd;
}
