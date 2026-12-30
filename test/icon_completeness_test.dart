import 'dart:io';

import 'package:aura_solar_icons/aura_solar_icons.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final styles = <String, Map<String, AuraIconData>>{
    'AuraIconsOutline': AuraIconsOutline.all,
    'AuraIconsLinear': AuraIconsLinear.all,
    'AuraIconsBold': AuraIconsBold.all,
    'AuraIconsBroken': AuraIconsBroken.all,
    'AuraIconsBoldDuotone': AuraIconsBoldDuotone.all,
    'AuraIconsLineDuotone': AuraIconsLineDuotone.all,
  };

  group('all 6 styles', () {
    for (final entry in styles.entries) {
      test('${entry.key} has an existing .vec asset for every icon', () {
        final icons = entry.value;
        for (final iconData in icons.values) {
          final assetFile = File(iconData.assetPath);
          expect(assetFile.existsSync(), isTrue, reason: '${iconData.assetPath} missing on disk');
        }
      });
    }
  });

  test('every gap is accounted for: the icon exists in every OTHER style', () {
    for (final gap in knownGaps) {
      final (missingFromStyle, iconName) = gap;
      for (final entry in styles.entries) {
        if (entry.key == missingFromStyle) {
          expect(entry.value.containsKey(iconName), isFalse,
              reason: '$iconName is listed as a known gap in $missingFromStyle but is actually present');
        } else {
          expect(entry.value.containsKey(iconName), isTrue,
              reason: '$iconName (gap in $missingFromStyle) should still exist in ${entry.key}');
        }
      }
    }
  });
}
