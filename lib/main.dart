import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'app/app.dart';

void main() {
  // Makes /work/hashfame a real shareable URL on web instead of
  // /#/work/hashfame. No-op on non-web platforms.
  usePathUrlStrategy();
  runApp(const PortfolioApp());
}
