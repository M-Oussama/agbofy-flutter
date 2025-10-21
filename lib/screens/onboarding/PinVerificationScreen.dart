import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/utils/ValidationUtils.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';

/// Step 3: PIN Verification Screen - Verify phone with PIN code
class PinVerificationScreen extends StatefulWidget {
  const PinVerificationScreen({Key? key}) : super(key: key);

  @override
  State<PinVerificationScreen> createState() => _PinVerificationScreenState();
}

class _PinVerificationScreenState extends State<PinVerificationScreen> {
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  final _onboardingService = OnboardingService();

  bool _isLoading = false;
  bool _canResend = false;
  int _resendCountdown = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    _timer?.cancel();
    super.dispose();
  }

  void _startResendTimer() {
    _canResend = false;
    _resendCountdown = 60;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCountdown > 0) {
        setState(() => _resendCountdown--);
      } else {
        setState(() => _canResend = true);
        timer.cancel();
      }
    });
  }

  String _getPin() {
    return _controllers.map((c) => c.text).join();
  }

  bool _isPinComplete() {
    return _getPin().length == 4;
  }

  Future<void> _verifyPin() async {
    if (!_isPinComplete()) {
      return;
    }

    final pin = _getPin();
    final validation = ValidationUtils.validatePin(pin);

    if (validation != null) {
      _showError(validation);
      return;
    }

    setState(() => _isLoading = true);

    try {
      // TODO: Call API to verify PIN
      // await _verifyPinWithApi(pin);

      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Save PIN
      await _onboardingService.setPinCode(pin);
      await _onboardingService.setCurrentStep(3);

      if (!mounted) return;

      // Navigate to business sector selection
      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingBusinessSectorRoute,
      );
    } catch (e) {
      if (!mounted) return;
      _showError('Code invalide. Veuillez réessayer.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _resendCode() async {
    if (!_canResend) return;

    try {
      // TODO: Call API to resend SMS
      // await _resendSmsVerification();

      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Code renvoyé avec succès'),
          backgroundColor: Color(0xFF4CAF50),
        ),
      );

      _startResendTimer();
    } catch (e) {
      if (!mounted) return;
      _showError('Erreur lors de l\'envoi du code');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final phoneNumber = _onboardingService.data.phoneNumber ?? '';

    return OnboardingScaffold(
      currentStep: 3,
      title: 'Vérification',
      subtitle: 'Entrez le code à 4 chiffres envoyé au $phoneNumber',
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  const SizedBox(height: 32),

                  // PIN input boxes
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(4, (index) {
                      return _buildPinBox(index);
                    }),
                  ),

                  const SizedBox(height: 32),

                  // Numeric keypad
                  _buildNumericKeypad(),

                  const SizedBox(height: 24),

                  // Resend code button
                  TextButton(
                    onPressed: _canResend ? _resendCode : null,
                    child: Text(
                      _canResend
                          ? 'Renvoyer le code'
                          : 'Renvoyer le code dans ${_resendCountdown}s',
                      style: TextStyle(
                        color: _canResend
                            ? const Color(0xFF4CAF50)
                            : Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Info box
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.orange[100]!,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.sms_outlined,
                          color: Colors.orange[700],
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Le code peut prendre quelques minutes pour arriver',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.orange[900],
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom button
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: OnboardingButton(
              text: 'Vérifier',
              onPressed: _isPinComplete() ? _verifyPin : null,
              isLoading: _isLoading,
              isEnabled: _isPinComplete() && !_isLoading,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPinBox(int index) {
    return Container(
      width: 50,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _controllers[index].text.isNotEmpty
              ? const Color(0xFF4CAF50)
              : Colors.grey[300]!,
          width: _controllers[index].text.isNotEmpty ? 2 : 1,
        ),
      ),
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          counterText: '',
        ),
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        onChanged: (value) {
          if (value.isNotEmpty) {
            // Move to next field
            if (index < 3) {
              _focusNodes[index + 1].requestFocus();
            } else {
              // Last field - unfocus and verify
              _focusNodes[index].unfocus();
              if (_isPinComplete()) {
                _verifyPin();
              }
            }
          } else {
            // Move to previous field on delete
            if (index > 0) {
              _focusNodes[index - 1].requestFocus();
            }
          }
          setState(() {});
        },
      ),
    );
  }

  Widget _buildNumericKeypad() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // Row 1: 1, 2, 3
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKeypadButton('1'),
              _buildKeypadButton('2'),
              _buildKeypadButton('3'),
            ],
          ),
          const SizedBox(height: 12),
          // Row 2: 4, 5, 6
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKeypadButton('4'),
              _buildKeypadButton('5'),
              _buildKeypadButton('6'),
            ],
          ),
          const SizedBox(height: 12),
          // Row 3: 7, 8, 9
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKeypadButton('7'),
              _buildKeypadButton('8'),
              _buildKeypadButton('9'),
            ],
          ),
          const SizedBox(height: 12),
          // Row 4: empty, 0, backspace
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 70, height: 60), // Empty space
              _buildKeypadButton('0'),
              _buildKeypadButton('⌫', isBackspace: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKeypadButton(String value, {bool isBackspace = false}) {
    return InkWell(
      onTap: () => _onKeypadTap(value, isBackspace),
      borderRadius: BorderRadius.circular(35),
      child: Container(
        width: 70,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(35),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Center(
          child: Text(
            value,
            style: TextStyle(
              fontSize: isBackspace ? 28 : 24,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  void _onKeypadTap(String value, bool isBackspace) {
    // Find the first empty field
    int currentIndex = -1;
    for (int i = 0; i < _controllers.length; i++) {
      if (_controllers[i].text.isEmpty) {
        currentIndex = i;
        break;
      }
    }

    if (isBackspace) {
      // Handle backspace - clear the last filled field
      for (int i = _controllers.length - 1; i >= 0; i--) {
        if (_controllers[i].text.isNotEmpty) {
          _controllers[i].clear();
          if (i > 0) {
            _focusNodes[i - 1].requestFocus();
          }
          setState(() {});
          return;
        }
      }
    } else {
      // Handle number input
      if (currentIndex != -1) {
        _controllers[currentIndex].text = value;
        if (currentIndex < _controllers.length - 1) {
          _focusNodes[currentIndex + 1].requestFocus();
        } else {
          _focusNodes[currentIndex].unfocus();
          if (_isPinComplete()) {
            _verifyPin();
          }
        }
        setState(() {});
      }
    }
  }
}
