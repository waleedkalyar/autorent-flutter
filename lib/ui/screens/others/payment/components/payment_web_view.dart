import 'dart:io';

import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentWebView extends StatefulWidget {
  final String paymentUrl; // e.g., passed from API or backend
  final String successRedirectUrl; // e.g., https://yourapp.com/payment-success

  const PaymentWebView({
    required this.paymentUrl,
    required this.successRedirectUrl,
    super.key,
  });

  @override
  State<PaymentWebView> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentWebView> {
  late final WebViewController _controller;
  bool _isLoading = true;

  String? _initialUrl;
  bool _hasLoadedOnce = false;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setUserAgent( 'Mozilla/5.0 (Linux; Android 10; Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/112.0.0.0 Mobile Safari/537.36',)
      ..enableZoom(false)
      ..setBackgroundColor(appSlate)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            if (!_hasLoadedOnce) {
              _initialUrl = url;
              _hasLoadedOnce = true;
            } else if (url == _initialUrl) {
              debugPrint("🔁 Detected reload of one-time-use URL! Preventing further actions.");
              return;
            }

            setState(() {
              _isLoading = false;
            });
            debugPrint("request url -> $url, success url -> ${widget.successRedirectUrl}");
            if (url == widget.successRedirectUrl || url.startsWith(widget.successRedirectUrl)) {
              Navigator.pop(context, true); // Payment successful
            }
          },
          onNavigationRequest: (request) {
            if (_initialUrl != null && request.url == _initialUrl) {
              debugPrint("🚫 Preventing re-navigation to initial payment URL. \n request url -> ${request.url} \n initial url -> $_initialUrl");
              return NavigationDecision.navigate;
             // return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onHttpError: (error) {
            debugPrint("⛵ http error on request: ${error.response?.statusCode} ${error.response?.headers.toString()}");
            setState(() {
              _isLoading = false;
            });
            if (context.mounted && Platform.isIOS) {
              context.showAppDialog(
                  dialog: AppSuccessDialog(
                title: "Something went wrong",
                message: "${error.response?.statusCode} ${error.response.toString()}",
                assetIcon: Assets.iconsBrokenLink,
                iconColor: appWhite,
                iconCircleColor: appRed,
                buttonColor: appRed,
                buttonText: "Go Back",
                onButtonClick: () {
                  Navigator.of(context).pop();
                },
              ));
            }
          },
          onWebResourceError: (error) {
            debugPrint("⛵ source error on request: ${error.description} ${error.errorType}");
            setState(() {
              _isLoading = false;
            });
            if (context.mounted) {
              // Optionally handle web errors here
              context.showAppDialog(
                  dialog: AppSuccessDialog(
                title: "Something went wrong",
                message: error.description,
                assetIcon: Assets.iconsBrokenLink,
                iconColor: appWhite,
                iconCircleColor: appRed,
                buttonColor: appRed,
                buttonText: "Go Back",
                onButtonClick: () {
                  Navigator.of(context).pop();
                },
              ));
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.paymentUrl));
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading
        ? const Align(
      alignment: Alignment.topCenter,
          child: SizedBox(
              height: 4,
              width: double.infinity,
              child: LinearProgressIndicator(
                backgroundColor: appBlue10,
                color: appBlue,
              ),
            ),
        )
        : WebViewWidget(controller: _controller);
  }
}
