import 'dart:async';
import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_outlined_button.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/screens/auth/vm/credentials_update_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CountdownTimer extends StatefulWidget {
  const CountdownTimer({super.key});

  @override
  _CountdownTimerState createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  int _start = 120; // 2 minutes (in seconds)
  late Timer _timer;
  bool _isTimerFinished = false;

  // Start the countdown timer
  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      setState(() {
        if (_start < 1) {
          _timer.cancel();
          _isTimerFinished = true;
        } else {
          _start--;
        }
      });
    });
  }

  // Function to handle OTP resend
  void _resendOTP() {
    setState(() {
      _start = 120; // Reset the timer to 2 minutes
      _isTimerFinished = false;
    });
    _startTimer();
    // Logic for sending OTP here (e.g., API call)
    var viewModel = context.read<CredentialsUpdateViewModel>();
    context.showProgressDialog(
        dialog:  WaitingDialog(status: "${AppLocalizations.of(context)?.resendingOtp}"));
    if (viewModel.forgotPasswordMode) {
      viewModel.sendForgotPasswordEmail(viewModel.forgotEmail ?? "").then(
          (message) {
        if (mounted) {
          Navigator.of(context).pop();
          context.showSnack(message: message);
        }
      }, onError: (e) {
        if (mounted) {
          Navigator.of(context).pop();
          context.showSnack(message: e);
        }
      });
    } else {
      viewModel.resendVerifyEmailOtp().then((message) {
        if (mounted) {
          Navigator.of(context).pop();
          context.showSnack(message: message);
        }
      }, onError: (e) {
        if (mounted) {
          Navigator.of(context).pop();
          context.showSnack(message: e);
        }
      });
    }
    // print("OTP Resent!");
  }

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int minutes = _start ~/ 60;
    int seconds = _start % 60;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _isTimerFinished
            ? AppOutlinedButton(
                color: appBlue,
                onPressed: _resendOTP,
                child: Text(
                  "${AppLocalizations.of(context)?.resendOtp}",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(color: appBlue),
                ))
            : RichText(
                textAlign: TextAlign.center,
                text: TextSpan(children: [
                  TextSpan(
                      text: "${AppLocalizations.of(context)?.youCanResendCodeIn} ",
                      style: Theme.of(context).textTheme.bodyMedium),
                  TextSpan(
                      text:
                          "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: appBlue, fontWeight: FontWeight.bold)),
                  TextSpan(
                      text: minutes > 0 ? ' ${AppLocalizations.of(context)?.minutes}' : ' ${AppLocalizations.of(context)?.seconds}',
                      style: Theme.of(context).textTheme.bodyMedium),
                ])),
      ],
    );
  }
}
