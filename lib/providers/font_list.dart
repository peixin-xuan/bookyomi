import 'package:anx_reader/l10n/generated/L10n.dart';
import 'package:anx_reader/main.dart';
import 'package:anx_reader/models/font_model.dart';
import 'package:anx_reader/utils/font_parser.dart';
import 'package:anx_reader/utils/get_path/get_base_path.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:io';

part 'font_list.g.dart';

@Riverpod(keepAlive: true)
class FontList extends _$FontList {
  @override
  Future<List<FontModel>> build() async {
    return await loadFonts();
  }

  Future<List<FontModel>> loadFonts() async {
    Directory fontDir = getFontDir();
    List<FontModel> fontList = [
      FontModel(
        label: L10n.of(navigatorKey.currentContext!).systemFont,
        name: 'system',
        path: '',
      ),
    ];

    // Bookyomi bundled fonts: use friendly Chinese labels.
    const bundledFontLabels = {
      'SourceHanSerifSC-Regular.otf': '思源宋体',
      'LXGWWenKai-Regular.ttf': '霞鹜文楷',
      'SourceHanSansSC-Variable.ttc': '思源黑体',
    };
    // Bookyomi: 固定内置字体顺序：霞鹜文楷 → 思源黑体 → 思源宋体
    const fontOrder = [
      'LXGWWenKai-Regular.ttf',
      'SourceHanSansSC-Variable.ttc',
      'SourceHanSerifSC-Regular.otf',
    ];
    final fontFiles = fontDir.listSync().toList();
    fontFiles.sort((a, b) {
      final an = a.path.split(Platform.pathSeparator).last;
      final bn = b.path.split(Platform.pathSeparator).last;
      final ai = fontOrder.indexOf(an);
      final bi = fontOrder.indexOf(bn);
      if (ai == -1 && bi == -1) return 0;
      if (ai == -1) return 1;
      if (bi == -1) return -1;
      return ai.compareTo(bi);
    });
    for (int i = 0; i < fontFiles.length; i++) {
      File element = fontFiles[i] as File;
      final fileName = element.path.split(Platform.pathSeparator).last;
      fontList.add(FontModel(
        label: bundledFontLabels[fileName] ?? getFontNameFromFile(element),
        name: 'customFont$i',
        path: fileName,
      ));
    }
    for (var font in fontList) {
      if (font.path.isEmpty) {
        continue;
      }

      final fontLoader = FontLoader(font.path);
      final fontData =
          await File(getFontDir().path + Platform.pathSeparator + font.path)
              .readAsBytes();

      fontLoader.addFont(Future.value(fontData.buffer.asByteData()));

      await fontLoader.load();
    }
    return fontList;
  }

  Future<void> refresh() async {
    state = AsyncData(await loadFonts());
  }
}
