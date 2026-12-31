import 'package:material_ui/material_ui.dart';

class CreateAccountScreen extends StatefulWidget {
  final VoidCallback? onLoginTap;
  final VoidCallback? onAccountCreated;

  const CreateAccountScreen({
    super.key,
    this.onLoginTap,
    this.onAccountCreated,
  });

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  static const _navy = Color(0xFF102A43);
  static const _green = Color(0xFF27C46B);
  static const _bg = Color(0xFFF8FAFC);
  static const _fieldBg = Color(0xFFF1F5F9);
  static const _border = Color(0xFFE2E8F0);
  static const _muted = Color(0xFF64748B);

  final TextEditingController _nameController = TextEditingController(
    text: 'Alex Thomas',
  );
  final TextEditingController _phoneController = TextEditingController(
    text: '+91 98470 54321',
  );
  final TextEditingController _emailController = TextEditingController(
    text: 'alex.thomas@keralamail.in',
  );
  final TextEditingController _plateController = TextEditingController(
    text: 'KL-08-BN-4021',
  );
  final TextEditingController _passwordController = TextEditingController(
    text: '••••••••••',
  );

  int _vehicleTypeIndex = 0; // 0: Car, 1: EV, 2: 2-Wheeler
  bool _acceptedTerms = true;

  final List<String> _vehicleTypes = const ['Car', 'EV', '2-Wheeler'];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _plateController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                children: [
                  const Text(
                    'Create ParkSmart ID',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: _muted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Create your account',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                      color: _navy,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Add your Kerala vehicle once for seamless gate entry and instant UPI passes.',
                    style: TextStyle(
                      fontSize: 14.5,
                      height: 1.4,
                      color: _muted,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: _border),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.03),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Full Name'),
                        _input(_nameController),
                        const SizedBox(height: 14),
                        _label('Mobile Number'),
                        _input(
                          _phoneController,
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 14),
                        _label('Email Address'),
                        _input(
                          _emailController,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 14),
                        _label('Primary Vehicle'),
                        Row(
                          children: List.generate(_vehicleTypes.length, (i) {
                            final selected = _vehicleTypeIndex == i;
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: i < _vehicleTypes.length - 1 ? 8 : 0,
                                ),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(999),
                                  onTap: () =>
                                      setState(() => _vehicleTypeIndex = i),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: selected ? _navy : _fieldBg,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      _vehicleTypes[i],
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: selected ? Colors.white : _navy,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 10),
                        _input(_plateController),
                        const SizedBox(height: 14),
                        _label('Create Password'),
                        _input(_passwordController, obscureText: true),
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () => setState(
                                () => _acceptedTerms = !_acceptedTerms,
                              ),
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: _acceptedTerms ? _navy : Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: _acceptedTerms ? _navy : _border,
                                  ),
                                ),
                                child: _acceptedTerms
                                    ? const Icon(
                                        Icons.check_rounded,
                                        size: 14,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Expanded(
                              child: Text(
                                "I agree to ParkSmart's Terms of Service and Privacy Policy.",
                                style: TextStyle(
                                  fontSize: 12.5,
                                  height: 1.35,
                                  color: _muted,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: FilledButton(
                            onPressed: _acceptedTerms
                                ? (widget.onAccountCreated ??
                                      () => _snack('Account created!'))
                                : null,
                            style: FilledButton.styleFrom(
                              backgroundColor: _green,
                              foregroundColor: _navy,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                            child: const Text(
                              'Create Account',
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(fontSize: 13.5, color: _muted),
                  ),
                  GestureDetector(
                    onTap:
                        widget.onLoginTap ?? () => Navigator.maybePop(context),
                    child: const Text(
                      'Log In',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: _navy,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: _navy,
        ),
      ),
    );
  }

  Widget _input(
    TextEditingController controller, {
    bool obscureText = false,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: const TextStyle(
        fontSize: 14.5,
        fontWeight: FontWeight.w500,
        color: _navy,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: _fieldBg,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _navy),
        ),
      ),
    );
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
