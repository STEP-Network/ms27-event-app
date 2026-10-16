import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';

/// Image sources the app meets: `https://…` (portal / Blob), `file://…` or an
/// absolute path (local copies, mock uploads) and `assets/…` (bundled logos).
ImageProvider msImageProvider(String url) {
  if (url.startsWith('assets/')) return AssetImage(url);
  if (url.startsWith('file://')) return FileImage(File(Uri.parse(url).toFilePath()));
  if (url.startsWith('/')) return FileImage(File(url));
  return CachedNetworkImageProvider(url);
}

/// Decodes an [ImageProvider] to a `dart:ui` image (for canvas drawing).
Future<ui.Image> loadUiImage(ImageProvider provider, {ImageConfiguration config = ImageConfiguration.empty}) {
  final completer = Completer<ui.Image>();
  final stream = provider.resolve(config);
  late final ImageStreamListener listener;
  listener = ImageStreamListener(
    (info, _) {
      if (!completer.isCompleted) completer.complete(info.image);
      stream.removeListener(listener);
    },
    onError: (error, stack) {
      if (!completer.isCompleted) completer.completeError(error, stack);
      stream.removeListener(listener);
    },
  );
  stream.addListener(listener);
  return completer.future;
}

/// Opens a URL only when it uses one of the schemes the app allows to leave it.
bool isSafeExternalUrl(String url) {
  final uri = Uri.tryParse(url);
  return uri != null && const {'http', 'https', 'tel', 'mailto'}.contains(uri.scheme);
}
