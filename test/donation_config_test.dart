// Copyright 2023 Insco. All rights reserved.
// This source code is licensed under the GNU General Public License v3.0.
// See the LICENSE file in the project root for full license information.

import 'package:flutter_test/flutter_test.dart';
import 'package:picguard/app/config.dart';
import 'package:picguard/i18n/i18n.g.dart';

void main() {
  group('AppConfig.donationProductIds', () {
    test('free flavor returns free donation product ids', () {
      final config = AppConfig.create(flavor: Flavor.free);
      expect(
        config.donationProductIds,
        equals([
          'pg_free_donate_0',
          'pg_free_donate_5',
          'pg_free_donate_10',
          'pg_free_donate_20',
        ]),
      );
    });

    test('pro flavor returns pro donation product ids', () {
      final config = AppConfig.create(flavor: Flavor.pro);
      expect(
        config.donationProductIds,
        equals([
          'pg_pro_donate_0',
          'pg_pro_donate_5',
          'pg_pro_donate_10',
          'pg_pro_donate_20',
        ]),
      );
    });
  });
}
