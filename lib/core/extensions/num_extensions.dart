import 'package:flutter/material.dart';

extension OnInt on int {
  SizedBox get vertical => SizedBox(height: toDouble());
  SizedBox get horizontal => SizedBox(width: toDouble());
}

extension OnDouble on double {
  double get inKm => this / 1000;
  double precison([int length = 2]) => double.parse(toStringAsFixed(length));
}
