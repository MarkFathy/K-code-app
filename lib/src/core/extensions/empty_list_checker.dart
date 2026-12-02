import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:k_code/src/config/res/assets.gen.dart';

extension ListExtensions<T> on List<T> {
  Widget checkEmptyList({required Widget child}) {
    return isEmpty
        ? Center(child: Lottie.asset(AppAssets.lottie.emptyCart))
        : child;
  }
}
