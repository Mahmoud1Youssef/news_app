import 'package:material_ui/material_ui.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.title,
    required this.hint,
    required this.controller,
    this.maxLines = 1,
    this.suffix,
    this.validator,
  });

  final String title;
  final String hint;
  final int? maxLines;
  final Widget? suffix;
  final Function(String?)? validator;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        SizedBox(height: 8),
        TextFormField(
          controller: controller,
          cursorColor: Color(0xFFC53030),
          style: Theme.of(context).textTheme.labelMedium,
          maxLines: maxLines,
          validator: validator != null
              ? (String? value) => validator!(value)
              : null,
          decoration: InputDecoration(hintText: hint, suffix: suffix),
        ),
      ],
    );
  }
}
