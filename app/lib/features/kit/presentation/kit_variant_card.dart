import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gal/gal.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/analytics/analytics_sink.dart';
import '../../../core/widgets/widgets.dart';
import 'kit_providers.dart';

/// One variant: heading, progressive image preview, editable post text and the
/// Save image / Copy text (/ Write with AI) buttons.
class KitVariantCard extends ConsumerStatefulWidget {
  const KitVariantCard({super.key, required this.index, required this.item, required this.lang, required this.aiEnabled});

  final int index;
  final KitItem item;
  final String lang;
  final bool aiEnabled;

  @override
  ConsumerState<KitVariantCard> createState() => _KitVariantCardState();
}

class _KitVariantCardState extends ConsumerState<KitVariantCard> {
  late final TextEditingController _post;
  bool _saving = false;

  String get _variantId => widget.item.spec.variantId;

  @override
  void initState() {
    super.initState();
    final stored = ref.read(kitPostStoreProvider).get(widget.lang, _variantId);
    _post = TextEditingController(text: stored ?? widget.item.defaultPost);
    _post.addListener(_persist);
  }

  @override
  void didUpdateWidget(KitVariantCard old) {
    super.didUpdateWidget(old);
    // The default text follows interests/session; an untouched field follows it.
    if (old.item.defaultPost != widget.item.defaultPost && _post.text == old.item.defaultPost) {
      _post.text = widget.item.defaultPost;
    }
  }

  void _persist() {
    final text = _post.text;
    ref.read(kitPostStoreProvider).set(widget.lang, _variantId, text == widget.item.defaultPost ? null : text);
  }

  @override
  void dispose() {
    _post.dispose();
    super.dispose();
  }

  Future<void> _save(AppLocalizations l10n) async {
    final toast = ref.read(toastControllerProvider.notifier);
    final image = ref.read(kitImageProvider(widget.item.spec)).value;
    if (image == null || _saving) return;
    setState(() => _saving = true);
    try {
      if (!await Gal.hasAccess()) {
        if (!await Gal.requestAccess()) {
          toast.show(l10n.kitSaveDenied);
          return;
        }
      }
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      await Gal.putImageBytes(bytes!.buffer.asUint8List(), name: 'ms27-$_variantId-${widget.lang}');
      ref.read(analyticsSinkProvider).count(AnalyticsKinds.kitSave, _variantId);
      toast.show(l10n.kitImageSaved);
    } on GalException catch (e) {
      toast.show(e.type == GalExceptionType.accessDenied ? l10n.kitSaveDenied : l10n.kitSaveFailed);
    } catch (_) {
      toast.show(l10n.kitSaveFailed);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _copy(AppLocalizations l10n) async {
    await Clipboard.setData(ClipboardData(text: _post.text));
    ref.read(analyticsSinkProvider).count(AnalyticsKinds.kitCopy, _variantId);
    ref.read(toastControllerProvider.notifier).show(l10n.kitTextCopied);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final image = ref.watch(kitImageProvider(widget.item.spec));
    final label = widget.item.variant.label;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0, 26, 0, 10),
          child: Text('${widget.index + 1}. $label', style: MsText.h2.copyWith(color: c.tx)),
        ),
        Semantics(
          image: true,
          label: l10n.kitImageLabel(widget.index + 1, label),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: AspectRatio(
              aspectRatio: 1200 / 627,
              child: ColoredBox(
                color: c.surf,
                child: switch (image) {
                  AsyncData(:final value) => RawImage(image: value, fit: BoxFit.cover),
                  AsyncError() => Center(child: Text(l10n.kitRenderFailed, style: MsText.small.copyWith(color: c.dim))),
                  _ => Center(child: Text(l10n.kitCreating, style: MsText.small.copyWith(color: c.dim))),
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _post,
          maxLines: null,
          minLines: 6,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          style: MsText.style(size: 14, weight: 400, height: 1.5, color: c.tx),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            hintText: l10n.kitPostLabel(widget.index + 1),
            semanticCounterText: l10n.kitPostLabel(widget.index + 1),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: MsButton.small(label: _saving ? l10n.kitSaving : l10n.kitSaveImage, onPressed: image.hasValue && !_saving ? () => _save(l10n) : null)),
            const SizedBox(width: 8),
            Expanded(child: MsButton.small(label: l10n.kitCopyText, variant: MsButtonVariant.ghost, onPressed: () => _copy(l10n))),
          ],
        ),
        if (widget.aiEnabled)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: MsButton.ghost(
              label: l10n.kitWriteWithAi,
              small: true,
              icon: const MsIcon('star', size: 16),
              onPressed: () => ref.read(toastControllerProvider.notifier).show(l10n.kitAiStub),
            ),
          ),
      ],
    );
  }
}
