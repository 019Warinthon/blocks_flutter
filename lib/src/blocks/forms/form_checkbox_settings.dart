import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Form-03: Payment / Checkout Form
///
/// Credit card payment form with card number masking, expiry, CVV, and billing details.
/// Web source: blocks.so/form-03
class FormCheckboxSettings extends StatefulWidget {
  final bool useScaffold;
  const FormCheckboxSettings({this.useScaffold = true, super.key, this.onPay});

  final void Function(Map<String, String> data)? onPay;

  @override
  State<FormCheckboxSettings> createState() => _Form03State();
}

class _Form03State extends State<FormCheckboxSettings> {
  final _cardCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController();
  final _zipCtrl = TextEditingController();
  bool _saveCard = false;
  String _cardType = '';

  @override
  void initState() {
    super.initState();
    _cardCtrl.addListener(_detectCardType);
  }

  void _detectCardType() {
    final n = _cardCtrl.text.replaceAll(' ', '');
    setState(() {
      if (n.startsWith('4')) {
        _cardType = 'visa';
      } else if (n.startsWith('5') || n.startsWith('2')) {
        _cardType = 'mc';
      } else if (n.startsWith('37') || n.startsWith('34')) {
        _cardType = 'amex';
      } else {
        _cardType = '';
      }
    });
  }

  @override
  void dispose() {
    _cardCtrl.dispose();
    _nameCtrl.dispose();
    _expiryCtrl.dispose();
    _cvvCtrl.dispose();
    _zipCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark
        ? AppColors.mutedForegroundDark
        : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final inputFill = isDark
        ? AppColors.inputDark
        : AppColors.inputBackgroundLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark
        ? AppColors.primaryForegroundDark
        : AppColors.primaryForegroundLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final secondary = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;

    OutlineInputBorder oborder([double w = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppColors.radiusMd),
      borderSide: BorderSide(color: border, width: w),
    );

    InputDecoration deco(String label, {Widget? prefix}) => InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.inter(fontSize: 13, color: muted),
      prefixIcon: prefix != null
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: prefix,
            )
          : null,
      prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      filled: true,
      fillColor: inputFill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: oborder(),
      enabledBorder: oborder(),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusMd),
        borderSide: BorderSide(color: fg, width: 1.5),
      ),
    );

    final bodyContent = Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Payment',
                style: GoogleFonts.inter(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: fg,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Enter your card details to complete your purchase.',
                style: GoogleFonts.inter(fontSize: 14, color: muted),
              ),
              const SizedBox(height: 24),

              // Order summary
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: secondary,
                  borderRadius: BorderRadius.circular(AppColors.radiusMd),
                  border: Border.all(color: border),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.chartIndigo.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.bolt_rounded,
                        size: 20,
                        color: AppColors.chartIndigo,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Blocks Pro',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: fg,
                            ),
                          ),
                          Text(
                            'Monthly subscription',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      r'$12.00',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: fg,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(AppColors.radiusXl),
                  border: Border.all(color: border),
                ),
                child: Column(
                  children: [
                    // Card number
                    TextField(
                      controller: _cardCtrl,
                      keyboardType: TextInputType.number,
                      maxLength: 19,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: fg,
                        letterSpacing: 1.2,
                      ),
                      decoration: deco(
                        'Card number',
                        prefix: Icon(
                          _cardType == 'visa'
                              ? Icons.credit_card_rounded
                              : _cardType == 'mc'
                              ? Icons.credit_card_rounded
                              : Icons.credit_card_outlined,
                          size: 18,
                          color: _cardType.isNotEmpty
                              ? AppColors.chartIndigo
                              : muted,
                        ),
                      ).copyWith(counterText: ''),
                    ),
                    const SizedBox(height: 12),

                    TextField(
                      controller: _nameCtrl,
                      style: GoogleFonts.inter(fontSize: 14, color: fg),
                      decoration: deco('Name on card'),
                    ),
                    const SizedBox(height: 12),

                    // Expiry + CVV row
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _expiryCtrl,
                            maxLength: 5,
                            style: GoogleFonts.inter(fontSize: 14, color: fg),
                            decoration: deco('MM/YY').copyWith(counterText: ''),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _cvvCtrl,
                            maxLength: 4,
                            obscureText: true,
                            keyboardType: TextInputType.number,
                            style: GoogleFonts.inter(fontSize: 14, color: fg),
                            decoration: deco(
                              'CVV',
                              prefix: Icon(
                                Icons.lock_outline_rounded,
                                size: 16,
                                color: muted,
                              ),
                            ).copyWith(counterText: ''),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    TextField(
                      controller: _zipCtrl,
                      keyboardType: TextInputType.number,
                      style: GoogleFonts.inter(fontSize: 14, color: fg),
                      decoration: deco('ZIP / Postal code'),
                    ),
                    const SizedBox(height: 16),

                    // Save card toggle
                    Row(
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: Checkbox(
                            value: _saveCard,
                            onChanged: (v) =>
                                setState(() => _saveCard = v ?? false),
                            activeColor: primary,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Save card for future payments',
                          style: GoogleFonts.inter(fontSize: 13, color: muted),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => widget.onPay?.call({
                    'card': _cardCtrl.text,
                    'name': _nameCtrl.text,
                  }),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: primaryFg,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppColors.radiusMd),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock_rounded, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        r'Pay $12.00',
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.shield_outlined,
                      size: 14,
                      color: AppColors.mutedForegroundLight,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Secured by SSL encryption',
                      style: GoogleFonts.inter(fontSize: 12, color: muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return widget.useScaffold
        ? Scaffold(backgroundColor: bg, body: bodyContent)
        : bodyContent;
  }
}
