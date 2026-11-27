import 'package:url_launcher/url_launcher.dart';

/// Single entry point for opening a URL, so every call site behaves the same.
///
/// Two things this handles that the previous per-widget `canLaunchUrl` +
/// `launchUrl` pairs did not:
///
///  * **Relative URLs.** The résumé ships inside `web/`, so it's referenced as
///    a root-relative path (`/Ashlin_Shalini_Resume.pdf`). A scheme-less URI
///    is not something `canLaunchUrl` reliably answers `true` for, which is
///    enough to leave a button silently dead. Resolving against [Uri.base]
///    first turns it into a real absolute URL before anything inspects it.
///  * **`canLaunchUrl` returning false as a veto.** On web it can report false
///    for perfectly openable URLs (it can't probe every scheme), and the old
///    code treated that as "do nothing". Here it's only a hint: if the launch
///    itself throws we give up, but we never refuse to try.
///
/// Returns true if the URL was handed off to the platform.
Future<bool> openExternalUrl(String url) async {
  if (url.trim().isEmpty) return false;

  // Relative ("/resume.pdf", "resume.pdf") -> absolute against the page origin.
  final uri = Uri.base.resolve(url.trim());

  try {
    return await launchUrl(uri, mode: LaunchMode.platformDefault);
  } catch (_) {
    return false;
  }
}
