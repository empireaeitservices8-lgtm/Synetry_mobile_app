import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/router.dart';

/// Country model containing dialing code, display code, hint and length rules
class CountryModel {
  final String name;
  final String code;
  final String dialCode;
  final String hint;
  final int maxDigits;

  const CountryModel({
    required this.name,
    required this.code,
    required this.dialCode,
    required this.hint,
    this.maxDigits = 10,
  });
}

class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  // List of countries with India (+91) as the primary/default country
  static const List<CountryModel> _supportedCountries = [
    CountryModel(
      name: 'India',
      code: 'IN',
      dialCode: '+91',
      hint: '98765 43210',
      maxDigits: 10,
    ),
    CountryModel(
      name: 'United States',
      code: 'US',
      dialCode: '+1',
      hint: '(555) 000-0000',
      maxDigits: 10,
    ),
    CountryModel(
      name: 'Canada',
      code: 'CA',
      dialCode: '+1',
      hint: '(555) 000-0000',
      maxDigits: 10,
    ),
    CountryModel(
      name: 'United Kingdom',
      code: 'GB',
      dialCode: '+44',
      hint: '7911 123456',
      maxDigits: 10,
    ),
    CountryModel(
      name: 'United Arab Emirates',
      code: 'AE',
      dialCode: '+971',
      hint: '50 123 4567',
      maxDigits: 9,
    ),
    CountryModel(
      name: 'Australia',
      code: 'AU',
      dialCode: '+61',
      hint: '412 345 678',
      maxDigits: 9,
    ),
    CountryModel(
      name: 'Germany',
      code: 'DE',
      dialCode: '+49',
      hint: '151 23456789',
      maxDigits: 11,
    ),
  ];

  late CountryModel _selectedCountry;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    // Default country set to India (+91)
    _selectedCountry = _supportedCountries.first;

    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });

    _phoneController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  /// Extracts pure digits entered by the user
  String get _rawDigits => _phoneController.text.replaceAll(RegExp(r'\D'), '');

  /// Checks if the entered number matches the required digit count
  bool get _isValid => _rawDigits.length == _selectedCountry.maxDigits;

  /// Shows the interactive country selector bottom sheet
  void _showCountryPicker() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Select Country',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.neutral,
                  ),
                ),
              ),
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _supportedCountries.length,
                  separatorBuilder: (_, __) =>
                      const Divider(height: 1, color: Color(0xFFF8FAFC)),
                  itemBuilder: (context, index) {
                    final country = _supportedCountries[index];
                    final isSelected = country.code == _selectedCountry.code;

                    return ListTile(
                      leading: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          country.code,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF334155),
                          ),
                        ),
                      ),
                      title: Text(
                        country.name,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.neutral,
                        ),
                      ),
                      trailing: Text(
                        country.dialCode,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          _selectedCountry = country;
                          _phoneController.clear();
                        });
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Displays help / FAQ modal
  void _showHelpDialog() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Need Help?',
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.neutral,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Please enter your active 10-digit mobile number to receive a 4-digit one-time password (OTP).\n\nIf you have trouble receiving codes, verify network coverage or reach out to support.',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    height: 1.5,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'Got it',
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Proceeds to OTP verification with the full phone number
  void _onGetCode() {
    if (!_isValid) return;

    final fullPhoneNumber =
        '${_selectedCountry.dialCode} ${_phoneController.text.trim()}';

    context.push(
      AppRouter.otpVerification,
      extra: fullPhoneNumber,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Light status bar with dark icons
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar: Back Button & Help Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Circular Back Button
                  InkWell(
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(AppRouter.welcome);
                      }
                    },
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFF1F5F9),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.03),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        color: Color(0xFF1E293B),
                        size: 26,
                      ),
                    ),
                  ),

                  // Pill Help Button
                  InkWell(
                    onTap: _showHelpDialog,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFAF8FF),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFFE9D5FF),
                          width: 1.2,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.help_outline_rounded,
                            size: 16,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Help',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 28),

                    // Lock Icon Badge
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F0FF),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.lock_rounded,
                        color: AppColors.primary,
                        size: 24,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Title
                    Text(
                      'Enter your phone number',
                      style: GoogleFonts.inter(
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: const Color(0xFF0F172A),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Subtitle
                    Text(
                      "We'll send a 4-digit verification code to log in or create your Synentry career pass.",
                      style: GoogleFonts.inter(
                        fontSize: 14.5,
                        height: 1.45,
                        color: const Color(0xFF64748B),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Phone Number Input Card
                    Container(
                      height: 58,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _isFocused
                              ? AppColors.primary
                              : const Color(0xFFE2E8F0),
                          width: _isFocused ? 1.5 : 1,
                        ),
                        boxShadow: [
                          if (_isFocused)
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.08),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Country selector
                          InkWell(
                            onTap: _showCountryPicker,
                            borderRadius: const BorderRadius.horizontal(
                              left: Radius.circular(16),
                            ),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Country Code Box
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: const Color(0xFFCBD5E1),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      _selectedCountry.code,
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.5,
                                        color: const Color(0xFF334155),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _selectedCountry.dialCode,
                                    style: GoogleFonts.inter(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF0F172A),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    size: 18,
                                    color: Color(0xFF64748B),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Vertical Divider
                          Container(
                            width: 1,
                            height: 28,
                            color: const Color(0xFFE2E8F0),
                          ),

                          const SizedBox(width: 12),

                          // Phone Text Field
                          Expanded(
                            child: TextField(
                              controller: _phoneController,
                              focusNode: _focusNode,
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                if (_selectedCountry.code == 'IN')
                                  _IndiaPhoneFormatter()
                                else if (_selectedCountry.code == 'US' ||
                                    _selectedCountry.code == 'CA')
                                  _UsPhoneFormatter()
                                else
                                  LengthLimitingTextInputFormatter(
                                    _selectedCountry.maxDigits,
                                  ),
                              ],
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF0F172A),
                                letterSpacing: 0.5,
                              ),
                              decoration: InputDecoration(
                                hintText: _selectedCountry.hint,
                                hintStyle: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFF94A3B8),
                                ),
                                border: InputBorder.none,
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 18),
                              ),
                              onSubmitted: (_) {
                                if (_isValid) _onGetCode();
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Security Label & Character Counter
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.check_circle_rounded,
                                size: 16,
                                color: Color(0xFF10B981),
                              ),
                              const SizedBox(width: 6),
                              // Text(
                              //   'Secured with end-to-end encryption',
                              //   style: GoogleFonts.inter(
                              //     fontSize: 12.5,
                              //     fontWeight: FontWeight.w400,
                              //     color: const Color(0xFF64748B),
                              //   ),
                              // ),
                            ],
                          ),
                          // Text(
                          //   '${_rawDigits.length}/${_selectedCountry.maxDigits}',
                          //   style: GoogleFonts.inter(
                          //     fontSize: 12.5,
                          //     fontWeight: FontWeight.w500,
                          //     color: const Color(0xFF64748B),
                          //   ),
                          // ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Action Button: "Get Verification Code"
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6C3CE9).withValues(
                                alpha: _isValid ? 0.35 : 0.15,
                              ),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: _isValid ? _onGetCode : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6C3CE9),
                            disabledBackgroundColor: const Color(0xFF6C3CE9)
                                .withValues(alpha: 0.65),
                            foregroundColor: Colors.white,
                            disabledForegroundColor:
                                Colors.white.withValues(alpha: 0.9),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Get Verification Code',
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.2,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                size: 19,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 36),

                    // "OR CONTINUE WITH" Divider
                    Row(
                      children: [
                        const Expanded(
                          child: Divider(
                            color: Color(0xFFE2E8F0),
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Text(
                            'OR CONTINUE WITH',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.8,
                              color: const Color(0xFF94A3B8),
                            ),
                          ),
                        ),
                        const Expanded(
                          child: Divider(
                            color: Color(0xFFE2E8F0),
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // Bottom Terms & Privacy Policy
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.inter(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    height: 1.45,
                    color: const Color(0xFF64748B),
                  ),
                  children: [
                    const TextSpan(
                      text:
                          'By continuing, you confirm acceptance of\nSynentry’s ',
                    ),
                    TextSpan(
                      text: 'Terms of Service',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                    const TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                    const TextSpan(text: '.'),
                  ],
                ),
              ),
            ),

            // iOS-style Home Indicator Bar
            Container(
              width: 135,
              height: 4.5,
              decoration: BoxDecoration(
                color: const Color(0xFFCBD5E1),
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

/// Phone Formatter for Indian 10-digit mobile numbers (XXXXX XXXXX format)
class _IndiaPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');

    if (digits.isEmpty) {
      return const TextEditingValue(text: '');
    }

    final cappedDigits = digits.length > 10 ? digits.substring(0, 10) : digits;

    final buffer = StringBuffer();
    if (cappedDigits.length <= 5) {
      buffer.write(cappedDigits);
    } else {
      buffer.write('${cappedDigits.substring(0, 5)} ${cappedDigits.substring(5)}');
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

/// Phone Formatter for US/CA numbers ((XXX) 000-0000 format)
class _UsPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');

    if (digits.isEmpty) {
      return const TextEditingValue(text: '');
    }

    final cappedDigits = digits.length > 10 ? digits.substring(0, 10) : digits;

    final buffer = StringBuffer();
    if (cappedDigits.isNotEmpty) {
      buffer.write('(');
      if (cappedDigits.length <= 3) {
        buffer.write(cappedDigits);
      } else {
        buffer.write('${cappedDigits.substring(0, 3)}) ');
        if (cappedDigits.length <= 6) {
          buffer.write(cappedDigits.substring(3));
        } else {
          buffer.write('${cappedDigits.substring(3, 6)}-');
          buffer.write(cappedDigits.substring(6));
        }
      }
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
