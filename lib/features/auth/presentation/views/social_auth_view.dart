import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/network/api_endpoints.dart';
import 'package:k_code/src/core/widgets/app_scaffold.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SocialAuthView extends StatefulWidget {
  final String provider;
  final void Function(String token, String? refreshToken) onAuthSuccess;

  const SocialAuthView({
    super.key,
    required this.provider,
    required this.onAuthSuccess,
  });

  @override
  State<SocialAuthView> createState() => _SocialAuthViewState();
}

class _SocialAuthViewState extends State<SocialAuthView> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _isHandled = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setUserAgent(
        'Mozilla/5.0 (Linux; Android 13; Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36',
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            _checkUrlForToken(url);
          },
          onPageFinished: (String url) {
            if (mounted) {
              setState(() {
                _isLoading = false;
              });
            }
            _checkUrlForToken(url);
          },
          onNavigationRequest: (NavigationRequest request) {
            if (_checkUrlForToken(request.url)) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(ApiEndpoints.socialRedirect(widget.provider)));
  }

  bool _checkUrlForToken(String url) {
    if (_isHandled) return true;
    final uri = Uri.tryParse(url);
    if (uri == null) return false;

    final token =
        uri.queryParameters['token'] ?? uri.queryParameters['access_token'];
    final refreshToken = uri.queryParameters['refresh_token'];

    if (token != null && token.isNotEmpty) {
      _isHandled = true;
      Navigator.of(context).pop();
      widget.onAuthSuccess(token, refreshToken);
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      safeTop: true,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            color: AppColors.whiteColor,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  color: AppColors.primaryColor,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                Expanded(
                  child: Text(
                    widget.provider == 'google'
                        ? LocaleKeys.authContinueWithGoogle
                        : widget.provider,
                    textAlign: TextAlign.center,
                    style: getTextStyle().s16.w600.textPrimaryColor,
                  ),
                ),
                SizedBox(width: 48.w),
              ],
            ),
          ),
          if (_isLoading)
            const LinearProgressIndicator(
              color: AppColors.berryColor,
              backgroundColor: AppColors.canvasColor,
            ),
          Expanded(
            child: WebViewWidget(controller: _controller),
          ),
        ],
      ),
    );
  }
}
