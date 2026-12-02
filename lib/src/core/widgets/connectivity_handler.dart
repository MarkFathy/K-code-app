import 'dart:async';
import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:k_code/src/core/helpers/helpers.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import 'package:k_code/src/core/widgets/no_internet_sheet.dart';

class ConnectivityHandler extends StatefulWidget {
  final Widget child;

  const ConnectivityHandler({super.key, required this.child});

  @override
  State<ConnectivityHandler> createState() => _ConnectivityHandlerState();
}

class _ConnectivityHandlerState extends State<ConnectivityHandler> {
  StreamSubscription? _subscription;
  bool isBottomSheetShown = false;

  @override
  void initState() {
    super.initState();

    _subscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> result,
    ) async {
      bool isOffline = result.first == ConnectivityResult.none;

      if (!mounted) return; // prevent crash after dispose

      if (isOffline && !isBottomSheetShown) {
        _showNoInternetSheet();
        isBottomSheetShown = true;
      } else if (!isOffline && isBottomSheetShown) {
        _closeBottomSheetSafely();
        isBottomSheetShown = false;
      }
    });
  }

  void _closeBottomSheetSafely() {
    if (Navigator.canPop(context)) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  void _showNoInternetSheet() {
    showNoInternetSheet(
      context,
      onTryAgain: () async {
        await Future.delayed(const Duration(milliseconds: 600), () async {
          if (await Helpers.checkInternetConnectivity()) {
            Go.back();
          }
        });
      },
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
