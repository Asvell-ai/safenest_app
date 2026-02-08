import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeAppState();
}

class _HomeAppState extends State<HomeScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _showCustomKeyboard = false;

  bool get _isFilled => _phoneController.text.replaceAll(' ', '').length == 9;

  @override
  void initState() {
    super.initState();

    _phoneController.addListener(() {
      final raw = _phoneController.text.replaceAll(' ', '');
      final formatted = _formatPhone(raw);
      if (_phoneController.text != formatted) {
        _phoneController.value = TextEditingValue(
          text: formatted,
          selection: TextSelection.collapsed(offset: formatted.length),
        );
      }
      setState(() {});
    });

    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _addDigit(String d) {
    final raw = _phoneController.text.replaceAll(' ', '');
    if (raw.length >= 9) return;
    _phoneController.text = raw + d;
  }

  void _backspace() {
    final raw = _phoneController.text.replaceAll(' ', '');
    if (raw.isEmpty) return;
    _phoneController.text = raw.substring(0, raw.length - 1);
  }

  String _formatPhone(String raw) {
    final chars = raw.split('');
    final buffer = StringBuffer();
    for (int i = 0; i < chars.length; i++) {
      buffer.write(chars[i]);
      if (i == 1 || i == 4) buffer.write(' ');
    }
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _focusNode.unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xff111315),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Text(
                  "Your Phone Number",
                  style: GoogleFonts.quicksand(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Input your phone number to receive verification codes",
                  style: GoogleFonts.quicksand(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xffE8E8E8),
                  ),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _phoneController,
                  focusNode: _focusNode,
                  readOnly: true,
                  style: GoogleFonts.quicksand(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  cursorColor: Colors.white,
                  decoration: InputDecoration(
                    counterText: "",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: const BorderSide(
                        color: Color(0xff00AE66),
                        width: 2,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(
                        color: _focusNode.hasFocus
                            ? const Color(0xff00AE66)
                            : const Color(0xff1F2226),
                        width: 2,
                      ),
                    ),
                    hintText: "77 777 7777",
                    hintStyle: GoogleFonts.quicksand(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff9C9C9C),
                    ),
                    fillColor: const Color(0xff1F2226),
                    filled: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.phone, color: Colors.white),
                          const SizedBox(width: 10),
                          Text(
                            "+998 ",
                            style: GoogleFonts.quicksand(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  onTap: () {
                    _focusNode.requestFocus();
                    setState(() => _showCustomKeyboard = true);
                  },
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
        floatingActionButton: Padding(
          padding: EdgeInsets.only(bottom: _showCustomKeyboard ? 100 : 16),
          child: SizedBox(
            width: 343,
            height: 50,
            child: ElevatedButton(
              onPressed: _isFilled
                  ? () {
                      Navigator.pushReplacementNamed(context, "/getsms");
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
                    Expanded(
                      child: GridView.count(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1.92,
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
                              _focusNode.unfocus();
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
      ),
    );
  }

  Widget _numKey(String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 54,
        width: 60,
        decoration: BoxDecoration(
          color: const Color(0xff1F2226),
          borderRadius: BorderRadius.circular(12),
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
        height: 54,
        width: 60,
        decoration: BoxDecoration(
          color: const Color(0xff1F2226),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(child: Icon(icon, color: Colors.white, size: 24)),
      ),
    );
  }
}
