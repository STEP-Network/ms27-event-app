import 'dart:ui' as ui;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/models/models.dart';
import '../../../core/storage/prefs.dart';
import '../../../core/widgets/ms_image.dart';
import '../../agenda/data/cached_agenda_repository.dart';
import '../../content/data/cached_content_repository.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../../program/data/cached_program_repository.dart';
import '../domain/kit_painter.dart';
import '../domain/kit_spec.dart';
import '../domain/kit_vars.dart';

part 'kit_providers.g.dart';

const _langKey = 'kit_lang';

/// EN / Dansk for the kit (prototype `st.kitLang`), persisted independently of
/// the UI language: a Danish user may well post in English.
@Riverpod(keepAlive: true)
class KitLangSetting extends _$KitLangSetting {
  @override
  String build() => ref.watch(prefsProvider).getString(_langKey) ?? 'en';

  Future<void> set(String lang) async {
    state = lang;
    await ref.read(prefsProvider).setString(_langKey, lang);
  }
}

/// Post texts the attendee edited, per language and variant.
class KitPostStore {
  const KitPostStore(this._prefs);
  final dynamic _prefs;

  static String _key(String lang, String variantId) => 'kit_post_${lang}_$variantId';

  String? get(String lang, String variantId) => _prefs.getString(_key(lang, variantId)) as String?;

  Future<void> set(String lang, String variantId, String? text) async {
    if (text == null) {
      await _prefs.remove(_key(lang, variantId));
    } else {
      await _prefs.setString(_key(lang, variantId), text);
    }
  }
}

@Riverpod(keepAlive: true)
KitPostStore kitPostStore(Ref ref) => KitPostStore(ref.watch(prefsProvider));

/// One variant ready to show: image spec, label and the default post text.
class KitItem {
  const KitItem({required this.spec, required this.variant, required this.defaultPost});
  final KitRenderSpec spec;
  final KitVariant variant;
  final String defaultPost;
}

class KitPlan {
  const KitPlan({required this.lang, required this.items, required this.hasPhoto});
  final String lang;
  final List<KitItem> items;
  final bool hasPhoto;
}

/// The five variants for the current language, profile, interests and session.
@riverpod
KitPlan? kitPlan(Ref ref) {
  final templates = ref.watch(kitTemplatesProvider).value;
  if (templates == null) return null;
  final lang = ref.watch(kitLangSettingProvider);
  final profile = ref.watch(profileProvider).value ?? const Profile();
  final lists = ref.watch(eventListsProvider).value ?? const EventLists();
  final sessions = ref.watch(sessionsProvider).value ?? const <Session>[];
  final agenda = ref.watch(agendaItemsProvider).value ?? const <AgendaItem>[];
  final copy = templates.of(lang);
  final vars = resolveKitVars(copy: copy, profile: profile, lists: lists, sessions: sessions, agenda: agenda, defaultSessionId: templates.defaultSessionId);
  final items = <KitItem>[];
  for (final (i, v) in copy.variants.indexed) {
    items.add(
      KitItem(
        variant: v,
        defaultPost: i < copy.posts.length ? vars.fill(copy.posts[i]) : '',
        spec: KitRenderSpec(
          index: i,
          variantId: v.id.isEmpty ? 'v$i' : v.id,
          kicker: vars.fill(v.kicker),
          headline: vars.fill(v.headline),
          subtitle: vars.fill(v.subtitle),
          gradient: [for (final c in templates.gradientFor(i, v)) colorFromHex(c)],
          accent: colorFromHex(templates.accentFor(i, v)),
          date: copy.date,
          venue: copy.venue,
          name: profile.name,
          role: profile.roleLine,
          photoUrl: profile.photoUrl,
          templateVersion: templates.version,
          lang: lang,
        ),
      ),
    );
  }
  return KitPlan(lang: lang, items: items, hasPhoto: profile.photoUrl != null);
}

@Riverpod(keepAlive: true)
Future<KitAssets> kitAssets(Ref ref) => KitAssets.load();

/// Keeps the last few rendered images alive (≈3 MB each) and lets older ones go.
@Riverpod(keepAlive: true)
class KitImageCache extends _$KitImageCache {
  final List<(String, void Function())> _links = [];

  @override
  int build() => 12;

  /// [release] closes the provider's keep-alive link when the entry is evicted.
  void retain(String key, void Function() release) {
    _links.removeWhere((e) => e.$1 == key);
    _links.add((key, release));
    while (_links.length > state) {
      _links.removeAt(0).$2();
    }
  }
}

/// Renders (once) the image for a spec; the photo is loaded from whatever source
/// the profile points at, and a photo that fails to load falls back to initials.
@riverpod
Future<ui.Image> kitImage(Ref ref, KitRenderSpec spec) async {
  ref.read(kitImageCacheProvider.notifier).retain(spec.cacheKey, ref.keepAlive().close);
  final assets = await ref.watch(kitAssetsProvider.future);
  ui.Image? photo;
  if (spec.photoUrl != null) {
    try {
      photo = await loadUiImage(msImageProvider(spec.photoUrl!));
    } catch (_) {
      photo = null;
    }
  }
  return renderKitImage(spec, assets, photo: photo);
}
