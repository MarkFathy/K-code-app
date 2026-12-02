import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:k_code/src/config/res/assets.gen.dart';
import 'package:k_code/src/core/enums/logic_enum.dart';

class StateBuilderWidget extends StatelessWidget {
  const StateBuilderWidget({
    super.key,
    required this.requestState,
    required this.onLoading,
    required this.onLoaded,
    this.onError,
  });
  final RequestState requestState;
  final Function() onLoading;
  final Function() onLoaded;
  final Function()? onError;

  @override
  Widget build(BuildContext context) {
    switch (requestState) {
      case RequestState.init:
        return const SizedBox();
      case RequestState.loading:
        return onLoading();
      case RequestState.loaded:
        return onLoaded();
      case RequestState.error:
        return onError != null
            ? onError!()
            : Lottie.asset(AppAssets.lottie.alert);
    }
  }
}
