import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';

/// Six digit boxes over one invisible text field (`input-otp` style): paste,
/// autofill of one-time codes and the numeric keyboard all work, the boxes only
/// render. [onCompleted] fires when the sixth digit lands.
class CodeInput extends StatefulWidget {
  const CodeInput({
    super.key,
    required this.controller,
    required this.label,
    this.onCompleted,
    this.enabled = true,
    this.error = false,
    this.autofocus = true,
  });

  final TextEditingController controller;
  final String label;
  final ValueChanged<String>? onCompleted;
  final bool enabled;
  final bool error;
  final bool autofocus;

  static const length = 6;

  @override
  State<CodeInput> createState() => _CodeInputState();
}

class _CodeInputState extends State<CodeInput> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_changed);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_changed);
    _focus.dispose();
    super.dispose();
  }

  void _changed() {
    setState(() {});
    if (widget.controller.text.length == CodeInput.length) widget.onCompleted?.call(widget.controller.text);
  }

  @override
  Widget build(BuildContext context) {
    final value = widget.controller.text;
    final focused = _focus.hasFocus;
    return Semantics(
      textField: true,
      label: widget.label,
      value: value,
      child: GestureDetector(
        onTap: widget.enabled ? () => _focus.requestFocus() : null,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < CodeInput.length; i++)
                  _Box(
                    char: i < value.length ? value[i] : '',
                    active: focused && (i == value.length || (i == CodeInput.length - 1 && value.length == CodeInput.length)),
                    error: widget.error,
                  ),
              ],
            ),
            // The real field: transparent, but still focusable and autofill-able.
            Opacity(
              opacity: 0,
              child: SizedBox(
                height: 56,
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focus,
                  enabled: widget.enabled,
                  autofocus: widget.autofocus,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(CodeInput.length)],
                  showCursor: false,
                  enableInteractiveSelection: false,
                  onTap: () => widget.controller.selection = TextSelection.collapsed(offset: widget.controller.text.length),
                  decoration: const InputDecoration(border: InputBorder.none, filled: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.char, required this.active, required this.error});

  final String char;
  final bool active;
  final bool error;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 120),
    width: 46,
    height: 56,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0x1FFFFFFF),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: error
            ? MsBrand.pink
            : active
                ? MsBrand.cyan
                : const Color(0x38FFFFFF),
        width: active || error ? 2 : 1,
      ),
    ),
    child: Text(char, style: MsText.style(size: 24, weight: 700, color: Colors.white)),
  );
}
