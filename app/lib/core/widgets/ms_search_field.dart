import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';
import '../../app/theme/ms_theme.dart';
import 'ms_icon.dart';

/// `.search`: 44 px surface field with a leading search glyph and a clear button.
class MsSearchField extends StatelessWidget {
  const MsSearchField({
    super.key,
    required this.controller,
    required this.hint,
    required this.semanticLabel,
    required this.clearLabel,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hint;
  final String semanticLabel;
  final String clearLabel;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: c.surf,
        borderRadius: BorderRadius.circular(MsRadius.field),
        border: Border.all(color: c.line),
      ),
      child: Row(
        children: [
          MsIcon('search', color: c.dim),
          const SizedBox(width: 10),
          Expanded(
            child: Semantics(
              label: semanticLabel,
              textField: true,
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                style: MsText.style(size: 15, weight: 500, color: c.tx),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  isCollapsed: true,
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  hintText: hint,
                  hintStyle: MsText.style(size: 15, weight: 500, color: c.dim),
                ),
              ),
            ),
          ),
          ValueListenableBuilder(
            valueListenable: controller,
            builder: (_, v, _) => v.text.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                    tooltip: clearLabel,
                    onPressed: () {
                      controller.clear();
                      onChanged?.call('');
                    },
                    icon: MsIcon('x', color: c.dim),
                  ),
          ),
        ],
      ),
    );
  }
}
