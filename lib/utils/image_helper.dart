import 'package:flutter/foundation.dart' show kIsWeb;

/// Returns the image URL, using a CORS proxy when running on Flutter Web.
/// This is needed because some image hosts (e.g. Pinterest) block cross-origin
/// requests enforced by the browser.
String getImageUrl(String url) {
  if (kIsWeb && url.isNotEmpty) {
    return 'https://images.weserv.nl/?url=${Uri.encodeComponent(url)}';
  }
  return url;
}
