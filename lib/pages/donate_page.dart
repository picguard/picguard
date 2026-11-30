// Copyright 2023 Insco. All rights reserved.
// This source code is licensed under the GNU General Public License v3.0.
// See the LICENSE file in the project root for full license information.

import 'dart:async';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:material_ui/material_ui.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../app/config.dart';
import '../constants/values.dart';
import '../generated/colors.gen.dart';
import '../i18n/i18n.g.dart';
import '../logger/logger.dart';
import '../widgets/widgets.dart';

/// 捐赠页面，通过应用内购买（非消耗型商品）支持开发者。
class DonatePage extends StatefulWidget {
  const DonatePage({super.key});

  @override
  State<DonatePage> createState() => _DonatePageState();
}

class _DonatePageState extends State<DonatePage> {
  final InAppPurchase _iap = InAppPurchase.instance;
  late final StreamSubscription<List<PurchaseDetails>> _subscription;

  bool _available = false;
  bool _loading = true;
  List<ProductDetails> _products = const [];

  @override
  void initState() {
    super.initState();
    _subscription = _iap.purchaseStream.listen(
      _onPurchaseUpdated,
      onError: (Object error, StackTrace stackTrace) {
        printErrorLog(error, stackTrace: stackTrace);
      },
    );
    unawaited(_initialize());
  }

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }

  Future<void> _initialize() async {
    try {
      final available = await _iap.isAvailable();
      if (!mounted) return;
      setState(() => _available = available);
      if (!available) {
        setState(() => _loading = false);
        return;
      }

      final response = await _iap.queryProductDetails(
        AppConfig.shared.donationProductIds.toSet(),
      );
      printDebugLog(
        'donation products: '
        '${response.productDetails.map((e) => e.id).toList()}, '
        'notFound: ${response.notFoundIDs}',
      );
      if (response.error != null) {
        printErrorLog(response.error!);
      }
      if (!mounted) return;

      final order = AppConfig.shared.donationProductIds;
      final products = [...response.productDetails]
        ..sort((a, b) => order.indexOf(a.id).compareTo(order.indexOf(b.id)));
      setState(() {
        _products = products;
        _loading = false;
      });
    } catch (error, stackTrace) {
      printErrorLog(error, stackTrace: stackTrace);
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _buy(ProductDetails product) async {
    final t = Translations.of(context);
    await EasyLoading.show(status: t.donatePage.purchasing);
    try {
      await _iap.buyNonConsumable(
        purchaseParam: PurchaseParam(productDetails: product),
      );
    } on Exception catch (error, stackTrace) {
      await EasyLoading.dismiss();
      if (!mounted) return;
      printErrorLog(error, stackTrace: stackTrace);
      await EasyLoading.showError(t.donatePage.purchaseError);
    }
  }

  Future<void> _restore() async {
    final t = Translations.of(context);
    await EasyLoading.show(status: t.donatePage.purchasing);
    try {
      await _iap.restorePurchases();

      /// 没有可恢复的购买时，商店不会推送事件，兜底关闭 loading。
      unawaited(
        Future<void>.delayed(const Duration(seconds: 3), () {
          if (mounted) EasyLoading.dismiss();
        }),
      );
    } on Exception catch (error, stackTrace) {
      await EasyLoading.dismiss();
      if (!mounted) return;
      printErrorLog(error, stackTrace: stackTrace);
      await EasyLoading.showError(t.donatePage.purchaseError);
    }
  }

  Future<void> _onPurchaseUpdated(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      printDebugLog(
        'donation purchase: ${purchase.productID}, '
        'status: ${purchase.status}',
      );
      if (purchase.status == PurchaseStatus.error) {
        printErrorLog(purchase.error ?? 'unknown purchase error');
      }

      /// 捐赠没有需要交付的内容，确认成功后完成交易即可。
      if (purchase.pendingCompletePurchase) {
        await _iap.completePurchase(purchase);
      }

      if (!mounted) continue;
      final t = Translations.of(context);
      switch (purchase.status) {
        case PurchaseStatus.pending:
          await EasyLoading.show(status: t.donatePage.purchasing);
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          await EasyLoading.showSuccess(t.donatePage.purchaseSuccess);
        case PurchaseStatus.error:
          await EasyLoading.showError(t.donatePage.purchaseError);
        case PurchaseStatus.canceled:
          await EasyLoading.dismiss();
      }
    }
  }

  String _tierName(Translations t, String productId) {
    final tier = productId.split('_').last;
    return t.donatePage.tiers[tier] ?? tier;
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bottom = MediaQuery.paddingOf(context).bottom;
    final isDark = Theme.of(context).brightness == .dark;
    final appName = t.appName(flavor: AppConfig.shared.flavor);
    final padding = EdgeInsets.fromLTRB(
      paddingSize,
      20,
      paddingSize,
      bottom + 20,
    );

    Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (!_available) {
      body = Center(
        child: Padding(
          padding: padding,
          child: Text(
            t.donatePage.notAvailable,
            textAlign: .center,
            style: const TextStyle(
              color: PGColors.secondaryTextColor,
              fontSize: 14,
            ),
          ),
        ),
      );
    } else if (_products.isEmpty) {
      body = Center(
        child: Padding(
          padding: padding,
          child: Text(
            t.donatePage.noProducts,
            textAlign: .center,
            style: const TextStyle(
              color: PGColors.secondaryTextColor,
              fontSize: 14,
            ),
          ),
        ),
      );
    } else {
      body = ListView(
        padding: padding,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              t.donatePage.description(appName: appName),
              style: TextStyle(
                color: isDark ? Colors.white : PGColors.secondaryTextColor,
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ),
          MineSectionGroup<void>(
            items: [
              for (final product in _products)
                MineSectionModel(
                  title: _tierName(t, product.id),
                  showIcon: false,
                  trailing: Text(
                    product.price,
                    style: const TextStyle(
                      color: PGColors.warnTextColor,
                      fontSize: 15,
                      fontWeight: .bold,
                    ),
                  ),
                  callback: () => _buy(product),
                ),
            ],
          ),
          Center(
            child: TextButton(
              style: ButtonStyle(
                tapTargetSize: .shrinkWrap,
                minimumSize: WidgetStateProperty.all(Size.zero),
                padding: WidgetStateProperty.all(
                  const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                ),
                backgroundColor: WidgetStateProperty.all(Colors.transparent),
                overlayColor: WidgetStateProperty.all(
                  PGColors.primaryBackgroundColor,
                ),
                elevation: WidgetStateProperty.all(0),
              ),
              onPressed: _restore,
              child: Text(
                t.donatePage.restore,
                style: const TextStyle(
                  color: PGColors.primaryColor,
                  fontSize: 16,
                  height: 1.43,
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: PGAppBar(
        titleName: t.donatePage.title,
        isDark: isDark,
        showBottom: false,
      ),
      body: body,
    );
  }
}
