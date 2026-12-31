import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class ParkSmartVerifyIdentityScreen extends StatefulWidget {
  const ParkSmartVerifyIdentityScreen({
    super.key,
    this.destination = '+1 (415) 890-4312',
    this.initialSeconds = 28,
    this.initialCode = const ['7', '4', '2', '9'],
    this.onBack,
    this.onVerify,
    this.onResend,
  });

  final String destination;
  final int initialSeconds;
  final List<String> initialCode;
  final VoidCallback? onBack;
  final void Function(String code)? onVerify;
  final VoidCallback? onResend;

  @override
  State<ParkSmartVerifyIdentityScreen> createState() =>
      _ParkSmartVerifyIdentityScreenState();
}

class _ParkSmartVerifyIdentityScreenState
    extends State<ParkSmartVerifyIdentityScreen> {
  static const int _otpLength = 4;

  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  Timer? _timer;
  late int _secondsRemaining;

  // Color Palette
  static const Color _bgColor = Color(0xFFF9FBFE);
  static const Color _navyPrimary = Color(0xFF1A2E52);
  static const Color _navyButton = Color(0xFF1E3A6E);
  static const Color _greenAccent = Color(0xFF18B565);
  static const Color _greenBadgeBg = Color(0xFFE7F7EE);
  static const Color _greenBadgeText = Color(0xFF14663C);
  static const Color _textSecondary = Color(0xFF5D6B7E);

  @override
  void initState() {
    super.initState();
    _secondsRemaining = widget.initialSeconds;

    _controllers = List.generate(_otpLength, (index) {
      final initial = index < widget.initialCode.length
          ? widget.initialCode[index]
          : '';
      return TextEditingController(text: initial);
    });

    _focusNodes = List.generate(_otpLength, (_) => FocusNode());

    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    if (_secondsRemaining <= 0) return;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  String get _code => _controllers.map((c) => c.text).join();

  String get _formattedTimer {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _handleResend() {
    if (_secondsRemaining > 0) return;
    for (final c in _controllers) {
      c.clear();
    }
    _focusNodes.first.requestFocus();
    widget.onResend?.call();
    setState(() => _secondsRemaining = widget.initialSeconds);
    _startCountdown();
  }

  void _handleVerify() {
    final code = _code;
    if (code.length < _otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter all 4 digits.')),
      );
      return;
    }
    widget.onVerify?.call(code);
  }

  void _handleBack() {
    if (widget.onBack != null) {
      widget.onBack!();
      return;
    }

    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // 1. Top Bar (Back Button & Code Sent Pill)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Material(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: const BorderSide(color: Color(0xFFE5ECF4)),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: _handleBack,
                      child: const SizedBox(
                        width: 44,
                        height: 44,
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: _navyPrimary,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: _greenBadgeBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(radius: 4, backgroundColor: _greenAccent),
                        SizedBox(width: 7),
                        Text(
                          'Code Sent',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _greenBadgeText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 220),

              // 2. Shield Badge
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: _greenBadgeBg,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFC8EBD6)),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.verified_user_outlined,
                  color: _greenAccent,
                  size: 32,
                ),
              ),

              const SizedBox(height: 22),

              // 3. Title & Destination Subtitle
              const Text(
                'Verify your identity',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: _navyPrimary,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 8),
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.45,
                    color: _textSecondary,
                  ),
                  children: [
                    const TextSpan(text: 'Enter the 4-digit code sent to '),
                    TextSpan(
                      text: '${widget.destination}.',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: _navyPrimary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // 4. 4-Digit OTP Boxes
              Row(
                children: List.generate(_otpLength, (index) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: index < _otpLength - 1 ? 12 : 0,
                      ),
                      child: _OtpDigitBox(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        onChanged: (value) {
                          if (value.isNotEmpty && index < _otpLength - 1) {
                            _focusNodes[index + 1].requestFocus();
                          }
                          setState(() {});
                        },
                        onBackspaceWhenEmpty: () {
                          if (index > 0) {
                            _controllers[index - 1].clear();
                            _focusNodes[index - 1].requestFocus();
                            setState(() {});
                          }
                        },
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 18),

              // 5. Resend Row & Timer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Didn't receive a code?",
                    style: TextStyle(fontSize: 14.5, color: _textSecondary),
                  ),
                  GestureDetector(
                    onTap: _secondsRemaining == 0 ? _handleResend : null,
                    child: Text(
                      _secondsRemaining > 0
                          ? 'Resend in $_formattedTimer'
                          : 'Resend code',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: _secondsRemaining == 0
                            ? _navyPrimary
                            : _textSecondary,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // 6. Verify & Continue Button
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: _handleVerify,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _navyButton,
                    foregroundColor: Colors.white,
                    elevation: 6,
                    shadowColor: _navyButton.withValues(alpha: 0.25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Verify & Continue',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.check_circle_outline_rounded, size: 21),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}

class _OtpDigitBox extends StatelessWidget {
  const _OtpDigitBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onBackspaceWhenEmpty,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onBackspaceWhenEmpty;

  static const Color _navyPrimary = Color(0xFF1A2E52);
  static const Color _navyBorder = Color(0xFF1E3A6E);
  static const Color _borderColor = Color(0xFFDCE4EF);

  @override
  Widget build(BuildContext context) {
    final hasValue = controller.text.isNotEmpty;

    return Focus(
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.backspace &&
            controller.text.isEmpty) {
          onBackspaceWhenEmpty();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: SizedBox(
        height: 76,
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          maxLength: 1,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: _navyPrimary,
          ),
          onChanged: (value) {
            if (value.length > 1) {
              controller.text = value.substring(value.length - 1);
              controller.selection = const TextSelection.collapsed(offset: 1);
            }
            onChanged(controller.text);
          },
          decoration: InputDecoration(
            counterText: '',
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                color: hasValue ? _navyBorder : _borderColor,
                width: hasValue ? 1.8 : 1.2,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: _navyBorder, width: 2.0),
            ),
          ),
        ),
      ),
    );
  }
}
