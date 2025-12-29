import 'package:flight_booking_app/core/theming/colors.dart';
import 'package:flight_booking_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController controller;
  final String? unfocusedLabel;
  final String? focusedLabel;
  final String? hint;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final int maxLines;

  const AppTextField({
    super.key,
    required this.controller,
    this.unfocusedLabel,
    this.focusedLabel,
    this.hint,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.leadingIcon,
    this.trailingIcon,
    this.validator,
    this.onChanged,
    this.onTap,
    this.maxLines = 1,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure;
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;

    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _togglePassword() {
    setState(() => _obscure = !_obscure);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 4.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: (_isFocused||widget.controller.text.isNotEmpty) ? AppColors.primary : AppColors.border,
          width: _isFocused ? 1.5.w : 1.w,
        ),
      ),
      child: TextFormField(
        focusNode: _focusNode,
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        obscureText: _obscure,
        enabled: widget.enabled,
        readOnly: widget.readOnly,
        maxLines: widget.maxLines,
        validator: widget.validator,
        onChanged: widget.onChanged,
        onTap: widget.onTap,
        decoration: InputDecoration(
          border: InputBorder.none,
    
          labelText:  (_isFocused || widget.controller.text.isNotEmpty) 
              ? widget.focusedLabel ?? widget.unfocusedLabel
              : widget.unfocusedLabel,
    
          labelStyle:  (_isFocused || widget.controller.text.isNotEmpty) 
              ? AppTextStyles.font13Regular(color: AppColors.primary)
              : AppTextStyles.font13Regular(color: AppColors.disabled),
    
          hintText: widget.hint,
          hintStyle: AppTextStyles.font13Regular(color: AppColors.disabled),
    
          prefixIcon:  (_isFocused || widget.controller.text.isNotEmpty)  ? null : widget.leadingIcon,
          suffixIcon: widget.obscureText
              ? IconButton(
                  icon: Icon(
                    _obscure ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.disabled,
                  ),
                  onPressed: _togglePassword,
                )
              : widget.trailingIcon,
        ),
      ),
    );
  }
}
