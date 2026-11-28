// Copyright 2023 Qiazo. All rights reserved.
// This source code is licensed under the GNU General Public License v3.0.
// See the LICENSE file in the project root for full license information.

import '../generated/assets.gen.dart';
import '../i18n/i18n.g.dart';

class AppConfig {
  factory AppConfig.create({Flavor flavor = Flavor.free}) {
    return shared = AppConfig._(flavor);
  }

  AppConfig._(this.flavor);

  final Flavor flavor;

  bool get isFree => flavor == Flavor.free;

  bool get isPro => !isFree;

  String get container => isPro ? 'picguard_pro' : 'picguard';

  String get iosAppId => isPro ? '6737562597' : '6737562561';

  String get androidPackageName =>
      isPro ? 'com.kjxbyz.picguard.pro' : 'com.kjxbyz.picguard';

  String get macAppId => iosAppId;

  String get microsoftProductId => isPro ? '9N0ZV9Q5SVCX' : '9NCC0LJBG7TB';

  String get snapName => isPro ? 'picguard-pro' : 'picguard';

  String get flathubAppId =>
      isPro ? 'com.kjxbyz.PicGuardPro' : 'com.kjxbyz.PicGuard';

  /// 捐赠产品 ID（非消耗型），按金额档位升序排列。
  List<String> get donationProductIds => isPro
      ? const [
          'pg_pro_donate_0',
          'pg_pro_donate_5',
          'pg_pro_donate_10',
          'pg_pro_donate_20',
        ]
      : const [
          'pg_free_donate_0',
          'pg_free_donate_5',
          'pg_free_donate_10',
          'pg_free_donate_20',
        ];

  String get trayIcon =>
      isPro ? Assets.logo.pro.trayIcon : Assets.logo.trayIcon;

  String get trayLogo =>
      isPro ? Assets.logo.pro.trayLogo.keyName : Assets.logo.trayLogo.keyName;

  static AppConfig shared = AppConfig.create();
}
