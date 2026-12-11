import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tindascan/core/widgets/success_check.dart';
import 'package:tindascan/features/sales/presentation/receipt_screen.dart';
import 'package:tindascan/features/settings/application/settings_providers.dart';
import 'package:tindascan/shared/models/sale.dart';
import 'package:tindascan/shared/models/store_settings.dart';

import '../../../helpers/pump_app.dart';

void main() {
  const sale = Sale(
    id: 's1',
    receiptNo: 'TS-20261211-0001',
    items: [
      SaleItem(
        productId: 'p1',
        barcode: '4800016644283',
        name: 'Lucky Me Pancit Canton',
        qty: 2,
        unitPriceCentavos: 1600,
        costPriceCentavos: 1250,
      ),
    ],
    totalCentavos: 3200,
    costTotalCentavos: 2500,
    amountTenderedCentavos: 5000,
    changeCentavos: 1800,
    cashierId: 'u1',
    cashierName: 'Rosa',
    dayKey: '2026-12-11',
  );

  testWidgets('success check keeps its square size on a phone-width screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    await tester.pumpApp(
      const ReceiptScreen(sale: sale),
      overrides: [
        storeSettingsProvider.overrideWith(
          (ref) => Stream.value(StoreSettings.fallback),
        ),
      ],
      disableAnimations: true,
    );
    await tester.pumpAndSettle();

    final check = tester.getSize(find.byType(SuccessCheck));
    expect(check, const Size.square(88));
  });
}
