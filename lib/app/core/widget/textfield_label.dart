import 'package:flutter/material.dart';
import 'package:trackr_app/app/core/theme/app_colors.dart';
import 'package:trackr_app/app/core/theme/font.dart';
import 'package:trackr_app/app/core/values/app_spacing.dart';

class TextfieldLabel extends StatefulWidget {
  final String? label;
  final TextEditingController controller;
  final String? hintText;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final String? errorText;
  final int? maxLines;
  final String? Function(String?)? validator;
  final bool enablePasswordValidation;
  final bool showPasswordToggle;

  const TextfieldLabel({
    super.key,
    this.label,
    required this.controller,
    this.hintText,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.errorText,
    this.maxLines = 1,
    this.validator,
    this.enablePasswordValidation = false,
    this.showPasswordToggle = false,
  });

  @override
  State<TextfieldLabel> createState() => _TextfieldLabelState();
}

class _TextfieldLabelState extends State<TextfieldLabel> {
  late final FocusNode _focusNode;
  String? _currentError;
  bool _isObscured = true;

  // Password regex pattern
  static final _passwordPattern = RegExp(
    r'^(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*()_+])[A-Za-z\d!@#$%^&*()_+]{8,}$',
  );

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _isObscured = widget.obscureText;

    _focusNode.addListener(() {
      if (mounted) setState(() {});
    });

    // Listen to text changes for real-time validation
    if (widget.enablePasswordValidation) {
      widget.controller.addListener(_validatePassword);
    }
  }

  @override
  void dispose() {
    if (widget.enablePasswordValidation) {
      widget.controller.removeListener(_validatePassword);
    }
    _focusNode.dispose();
    super.dispose();
  }

  void _validatePassword() {
    final text = widget.controller.text;
    String? error;

    if (text.isNotEmpty && widget.enablePasswordValidation) {
      if (text.length < 8) {
        error = 'Password minimal 8 karakter';
      } else if (!RegExp(r'(?=.*[A-Z])').hasMatch(text)) {
        error = 'Password harus mengandung huruf besar';
      } else if (!RegExp(r'(?=.*\d)').hasMatch(text)) {
        error = 'Password harus mengandung angka';
      } else if (!RegExp(r'(?=.*[!@#$%^&*()_+])').hasMatch(text)) {
        error = 'Password harus mengandung simbol (!@#^&*()_+&)';
      } else if (!_passwordPattern.hasMatch(text)) {
        error = 'Format password tidak valid';
      }
    }

    if (_currentError != error) {
      setState(() {
        _currentError = error;
      });
    }
  }

  Color _borderColor() {
    final errorText = widget.errorText ?? _currentError;
    if (errorText != null && errorText.isNotEmpty) {
      return Colors.redAccent;
    }
    if (_focusNode.hasFocus) {
      return AppColors.primaryGreen;
    }
    return Colors.grey[600]!;
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = _borderColor();
    final errorText = widget.errorText ?? _currentError;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: AppFonts.bodyLarge.copyWith(color: Colors.white),
          ),
          SizedBox(height: AppSpacing.x1),
        ],

        Container(
          height: 58,
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(AppSpacing.x2),
            border: Border.all(color: borderColor, width: 1),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.x4,
            vertical: AppSpacing.x2,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (widget.prefixIcon != null) ...[
                IconTheme(
                  data: IconThemeData(
                    color: _focusNode.hasFocus
                        ? AppColors.primaryGreen
                        : Colors.grey[400],
                    size: 20,
                  ),
                  child: widget.prefixIcon!,
                ),
                SizedBox(width: AppSpacing.x3),
              ],

              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TextField(
                    focusNode: _focusNode,
                    controller: widget.controller,
                    keyboardType: widget.keyboardType,
                    obscureText: widget.showPasswordToggle
                        ? _isObscured
                        : widget.obscureText,
                    maxLines: 1,
                    textAlignVertical: TextAlignVertical.center,
                    style: AppFonts.bodyLarge.copyWith(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: widget.hintText,
                      hintStyle: AppFonts.bodyLarge.copyWith(
                        color: Colors.grey[500],
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ),

              // Password toggle button
              if (widget.showPasswordToggle) ...[
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isObscured = !_isObscured;
                    });
                  },
                  child: Icon(
                    _isObscured ? Icons.visibility_off : Icons.visibility,
                    color: _focusNode.hasFocus
                        ? AppColors.primaryGreen
                        : Colors.grey[400],
                    size: 20,
                  ),
                ),
              ],
            ],
          ),
        ),

        if (errorText != null && errorText.isNotEmpty) ...[
          SizedBox(height: AppSpacing.x1),
          Text(
            errorText,
            style: AppFonts.bodyMedium.copyWith(color: Colors.redAccent),
          ),
        ],

        // Password requirements indicator (only show when password validation is enabled)
        if (widget.enablePasswordValidation && _focusNode.hasFocus) ...[
          SizedBox(height: AppSpacing.x2),
          _buildPasswordRequirements(),
        ],
      ],
    );
  }

  Widget _buildPasswordRequirements() {
    final text = widget.controller.text;

    return Container(
      padding: EdgeInsets.all(AppSpacing.x3),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(AppSpacing.x2),
        border: Border.all(color: Colors.grey[700]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Password harus mengandung:',
            style: AppFonts.bodySmall.copyWith(
              color: Colors.grey[400],
              fontWeight: AppFonts.medium,
            ),
          ),
          SizedBox(height: AppSpacing.x2),
          _buildRequirementItem('Minimal 8 karakter', text.length >= 8),
          _buildRequirementItem(
            'Huruf besar (A-Z)',
            RegExp(r'(?=.*[A-Z])').hasMatch(text),
          ),
          _buildRequirementItem(
            'Angka (0-9)',
            RegExp(r'(?=.*\d)').hasMatch(text),
          ),
          _buildRequirementItem(
            'Simbol (!@#^&*()_+&)',
            RegExp(r'(?=.*[!@#$%^&*()_+])').hasMatch(text),
          ),
        ],
      ),
    );
  }

  Widget _buildRequirementItem(String text, bool isValid) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.x1),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isValid ? AppColors.primaryGreen : Colors.grey[500],
            size: 16,
          ),
          SizedBox(width: AppSpacing.x2),
          Text(
            text,
            style: AppFonts.bodySmall.copyWith(
              color: isValid ? AppColors.primaryGreen : Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}
