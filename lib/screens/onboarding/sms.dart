import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SmsCodeScreen extends StatefulWidget {
  const SmsCodeScreen({super.key});

  @override
  State<SmsCodeScreen> createState() => _SmsCodeScreenState();
}

class _SmsCodeScreenState extends State<SmsCodeScreen> {
  final int codeLength = 5;
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  bool _showCustomKeyboard = false;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(codeLength, (_) => TextEditingController());
    _focusNodes = List.generate(codeLength, (_) => FocusNode());

    for (var node in _focusNodes) {
      node.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    for (var n in _focusNodes) {
      n.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    setState(() {});
  }

  void _addDigit(String d) {
    for (int i = 0; i < _controllers.length; i++) {
      if (_controllers[i].text.isEmpty) {
        _controllers[i].text = d;
        setState(() {});
        if (i < _controllers.length - 1) _focusNodes[i + 1].requestFocus();
        break;
      }
    }
  }

  void _backspace() {
    for (int i = _controllers.length - 1; i >= 0; i--) {
      if (_controllers[i].text.isNotEmpty) {
        _controllers[i].clear();
        setState(() {});
        _focusNodes[i].requestFocus();
        break;
      }
    }
  }

  Widget _numKey(String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      
      child: Container(
        width: 50,
        height: 55,
        decoration: BoxDecoration(
          color: const Color(0xff1F2226),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.quicksand(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _iconKey({required IconData icon, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 55,
        height: 54,
        decoration: BoxDecoration(
          color: const Color(0xff1F2226),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Center(child: Icon(icon, color: Colors.white, size: 24)),
      ),
    );
  }

  bool get _isFilled => _controllers.every((c) => c.text.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff111315),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SafeArea(
            child: GestureDetector(
              onTap: () {
                for (var n in _focusNodes) {
                  n.unfocus();
                }
                setState(() => _showCustomKeyboard = false);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 62),
                    Text(
                      "Verify Code",
                      style: GoogleFonts.quicksand(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Enter the code sent to verify your phone number",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.quicksand(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xffE8E8E8),
                      ),
                    ),
                    const SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(codeLength, (index) {
                        return SizedBox(
                          width: 62,
                          height: 70,

                          child: TextFormField(
                            controller: _controllers[index],
                            focusNode: _focusNodes[index],
                            maxLength: 1,
                            readOnly: true,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.quicksand(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                            cursorColor: Colors.white,
                            decoration: InputDecoration(
                              counterText: "",
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: const BorderSide(
                                  color: Color(0xff00AE66),
                                  width: 2,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide(
                                  color: _focusNodes[index].hasFocus
                                      ? const Color(0xff00AE66)
                                      : const Color(0xff1F2226),
                                  width: 2,
                                ),
                              ),
                              filled: true,
                              fillColor: const Color(0xff1F2226),
                            ),
                            onTap: () {
                              _focusNodes[index].requestFocus();
                              setState(() => _showCustomKeyboard = true);
                            },
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: _showCustomKeyboard ? 100 : 16),
        child: SizedBox(
          width: 343,
          height: 50,
          child: ElevatedButton(
            onPressed: _isFilled
                ? () {
                    Navigator.pushReplacementNamed(context, "/setpassword");
                  }
                : null,
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith<Color>((
                states,
              ) {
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
              "Continue",
              style: GoogleFonts.quicksand(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
      bottomSheet: _showCustomKeyboard
          ? Container(
              color: const Color(0xff0E0F10),
              height: 280,
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  SizedBox(
                    height: 180,
                    child: GridView.count(
                      crossAxisCount: 3,
                      mainAxisSpacing: 5,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.93,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        for (var i = 1; i <= 9; i++)
                          _numKey(
                            i.toString(),
                            onTap: () => _addDigit(i.toString()),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _numKey(
                          'OK',
                          onTap: () {
                            for (var node in _focusNodes) {
                              node.unfocus();
                            }
                            setState(() => _showCustomKeyboard = false);
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _numKey('0', onTap: () => _addDigit('0')),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _iconKey(
                          icon: Icons.backspace,
                          onTap: _backspace,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          : null,
    );
  }
}
