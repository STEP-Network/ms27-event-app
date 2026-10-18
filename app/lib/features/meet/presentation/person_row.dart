import 'package:flutter/material.dart';

import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';

/// `.person`: avatar, name (+ small flag), role, optional third line, trailing
/// action. Used by the Meet list, People I met and the inbox.
class PersonRow extends StatelessWidget {
  const PersonRow({super.key, required this.person, required this.onTap, this.flag, this.thirdLine, this.trailing});

  final Person person;
  final VoidCallback onTap;
  final String? flag;
  final String? thirdLine;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Container(
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.line))),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              button: true,
              label: person.name,
              child: InkWell(
                onTap: onTap,
                child: Row(
                  children: [
                    MsAvatar(name: person.name, color: person.color, imageUrl: person.photoUrl),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              text: person.name,
                              style: MsText.bold15.copyWith(color: c.tx),
                              children: [if (flag != null) TextSpan(text: '  $flag', style: MsText.small.copyWith(color: c.ok, fontWeight: FontWeight.w600))],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(person.role, style: MsText.small.copyWith(color: c.dim), maxLines: 2, overflow: TextOverflow.ellipsis),
                          if (thirdLine != null) Text(thirdLine!, style: MsText.small.copyWith(color: c.dim)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 10), trailing!],
        ],
      ),
    );
  }
}

/// Coloured status text at the end of a row ("Wants to meet", "12:30").
class StatusText extends StatelessWidget {
  const StatusText(this.text, {super.key, required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Text(text, style: MsText.small.copyWith(color: color, fontWeight: FontWeight.w700));
}
