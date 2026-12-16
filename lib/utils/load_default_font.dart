import 'dart:io';

import 'package:anx_reader/utils/get_path/get_base_path.dart';
import 'package:flutter/services.dart';

Future<void> loadDefaultFont() async {
  final fontDir = getFontDir();
  // Bundled fonts are copied to the user font dir on first launch.
  // (SourceHanSerifSC-Bold is registered via pubspec fonts: for UI text.)
  const bundledFonts = [
    'assets/fonts/SourceHanSerifSC-Regular.otf',
    'assets/fonts/LXGWWenKai-Regular.ttf',
    'assets/fonts/SourceHanSansSC-Variable.ttc',
  ];
  for (final asset in bundledFonts) {
    final name = asset.split('/').last;
    final target = File('${fontDir.path}/$name');
    if (target.existsSync()) continue;
    final data = await rootBundle.load(asset);
    target.writeAsBytesSync(data.buffer.asUint8List());
  }
}
