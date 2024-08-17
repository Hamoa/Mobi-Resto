import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../theme/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final String? prefixText;
  final String? suffixText;
  final bool? isDrescribleField;
  final bool? enableField;
  final VoidCallback? onTap;

  CustomTextField(
      {Key? key,
      required this.controller,
      this.labelText,
      this.hintText,
      this.prefixIcon,
      this.suffixIcon,
      this.prefixText,
      this.suffixText,
      this.isDrescribleField,
      this.enableField,
      this.onTap});

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      enabled: widget.enableField,
      cursorColor: AppColors.primary,
      onTap: widget.onTap,
      maxLines: widget.isDrescribleField == true ? 3 : 1,
      decoration: InputDecoration(
        labelText: widget.labelText,
        focusColor: AppColors.primary,
        isDense: true,
        fillColor: Colors.grey[100],
        filled: true,
        contentPadding: widget.isDrescribleField == true
            ? const EdgeInsets.all(10.0)
            : const EdgeInsets.all(8.0),
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
        suffixIcon: widget.suffixIcon != null ? Icon(widget.suffixIcon) : null,
        prefixText: widget.prefixText != null ? widget.prefixText : null,
        suffixText: widget.suffixText == null ? widget.suffixText : null,
        suffixStyle: TextStyle(
          color: AppColors.black,
          fontWeight: FontWeight.w400,
        ),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color:
                AppColors.primary, // Couleur des bordures lorsqu'il est cliqué
            width: 1.5, // Épaisseur des bordures lorsqu'il est cliqué
          ),
        ),
      ),
    );
  }
}
