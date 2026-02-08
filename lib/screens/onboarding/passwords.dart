import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SetPassword extends StatefulWidget {
  const SetPassword({super.key});

  @override
  State<SetPassword> createState() => _SetPasswordState();
}

class _SetPasswordState extends State<SetPassword> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  bool _showPassword = false;
  bool _showConfirm = false;
  bool _submitted = false;

  String get _password => _passwordController.text;
  String get _confirm => _confirmController.text;

  bool get _isTooShort => _submitted && _password.length < 8;
  bool get _isMatch => _password == _confirm && _password.isNotEmpty;
  bool get _isWrong =>
      _submitted && _confirm.isNotEmpty && _password != _confirm && !_isTooShort;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color getBorderColor({required bool isConfirmField}) {
      if (isConfirmField) {
        if (_isMatch) return const Color(0xff00AE66);
        if (_isWrong) return const Color(0xffE53935);
      } else {
        if (_isTooShort) return const Color(0xffE53935);
      }
      return const Color(0xff1F2226);
    }

    Color getLockColor({required bool isConfirmField}) {
      if (isConfirmField) {
        if (_isMatch) return const Color(0xff00AE66);
        if (_isWrong) return const Color(0xffE53935);
      } else {
        if (_isTooShort) return const Color(0xffE53935);
      }
      return Colors.white;
    }

    return Scaffold(
      backgroundColor: const Color(0xff111315),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            Text(
              "Create New Password",
              style: GoogleFonts.quicksand(
                fontSize: 28,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Please enter your new password",
              style: GoogleFonts.quicksand(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xffC1C1C1),
              ),
            ),
            const SizedBox(height: 32),

         
            _buildPasswordField(
              controller: _passwordController,
              hint: "New Password",
              obscure: !_showPassword,
              onEyeTap: () => setState(() => _showPassword = !_showPassword),
              borderColor: getBorderColor(isConfirmField: false),
              lockColor: getLockColor(isConfirmField: false),
            ),

            if (_isTooShort)
              Padding(
                padding: const EdgeInsets.only(top: 10, left: 8),
                child: Text(
                  "Password must be at least 8 characters!",
                  style: GoogleFonts.quicksand(
                    color: const Color(0xffE53935),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),

            const SizedBox(height: 24),

            _buildPasswordField(
              controller: _confirmController,
              hint: "Re-enter Password",
              obscure: !_showConfirm,
              onEyeTap: () => setState(() => _showConfirm = !_showConfirm),
              borderColor: getBorderColor(isConfirmField: true),
              lockColor: getLockColor(isConfirmField: true),
              onSubmitted: _handleSubmit,
            ),

            if (_isWrong)
              Padding(
                padding: const EdgeInsets.only(top: 10, left: 8),
                child: Text(
                  "Passwords do not match!",
                  style: GoogleFonts.quicksand(
                    color: const Color(0xffE53935),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
          ],
        ),
      ),

 
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: SizedBox(
          width: 343,
          height: 52,
          child: ElevatedButton(
            onPressed: _password.isNotEmpty && _confirm.isNotEmpty
                ? () {
                    setState(() => _submitted = true);

                    if (_password.length < 8) {
                      return;
                    }

                    if (_isMatch) {
                      FocusScope.of(context).unfocus();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: const Color(0xff00AE66),
                          content: Text(
                            "✅ Password created successfully!",
                            style: GoogleFonts.quicksand(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      );
                    }
                  }
                : null,
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
                if (states.contains(WidgetState.disabled)) {
                  return const Color(0xff1F2226);
                }
                return const Color(0xff00AE66);
              }),
              elevation: WidgetStateProperty.all(0),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
            child: Text(
              "Done",
              style: GoogleFonts.quicksand(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hint,
    required bool obscure,
    required VoidCallback onEyeTap,
    required Color borderColor,
    required Color lockColor,
    void Function(String)? onSubmitted,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      cursorColor: Colors.white,
      style: GoogleFonts.quicksand(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      textInputAction: TextInputAction.done,
      onFieldSubmitted: onSubmitted,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor, width: 2),
          borderRadius: BorderRadius.circular(100),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor, width: 2),
          borderRadius: BorderRadius.circular(100),
        ),
        fillColor: const Color(0xff1F2226),
        filled: true,
        hintText: hint,
        hintStyle: GoogleFonts.quicksand(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: const Color(0xff9C9C9C),
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SvgPicture.asset(
            "assets/icons/lock.svg",
            height: 22,
            width: 22,
            colorFilter: ColorFilter.mode(lockColor, BlendMode.srcIn),
          ),
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 10),
          child: IconButton(
            onPressed: onEyeTap,
            icon: Icon(
              obscure
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  void _handleSubmit(String _) {
    setState(() => _submitted = true);
  }
}
