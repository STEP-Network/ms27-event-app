import 'package:flutter/material.dart';

import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';

/// `.field.plain`: surface box with a small label and a borderless input that
/// commits its value when focus leaves (or on submit).
class ProfileField extends StatefulWidget {
  const ProfileField({super.key, required this.label, required this.value, required this.onCommit, this.hint, this.autofillHints, this.textInputAction = TextInputAction.next});

  final String label;
  final String value;
  final ValueChanged<String> onCommit;
  final String? hint;
  final Iterable<String>? autofillHints;
  final TextInputAction textInputAction;

  @override
  State<ProfileField> createState() => _ProfileFieldState();
}

class _ProfileFieldState extends State<ProfileField> {
  late final TextEditingController _controller = TextEditingController(text: widget.value);
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (!_focus.hasFocus) _commit();
    });
  }

  @override
  void didUpdateWidget(ProfileField old) {
    super.didUpdateWidget(old);
    // Follow external changes (sync) while the user is not typing here.
    if (old.value != widget.value && !_focus.hasFocus && _controller.text != widget.value) _controller.text = widget.value;
  }

  void _commit() {
    final text = _controller.text.trim();
    if (text != widget.value) widget.onCommit(text);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      decoration: BoxDecoration(color: c.surf, border: Border.all(color: c.line), borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label, style: MsText.style(size: 11.5, weight: 400, color: c.dim)),
          TextField(
            controller: _controller,
            focusNode: _focus,
            autofillHints: widget.autofillHints,
            textInputAction: widget.textInputAction,
            textCapitalization: TextCapitalization.words,
            onSubmitted: (_) => _commit(),
            style: MsText.style(size: 16, weight: 500, color: c.tx),
            cursorColor: MsBrand.cyan,
            decoration: InputDecoration(
              isCollapsed: true,
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 4),
              hintText: widget.hint,
              hintStyle: MsText.style(size: 16, weight: 500, color: c.dim),
              semanticCounterText: widget.label,
            ),
          ),
        ],
      ),
    );
  }
}
