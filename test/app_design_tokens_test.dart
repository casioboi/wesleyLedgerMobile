import 'package:flutter_test/flutter_test.dart';
import 'package:wesley_ledger_mobile/core/theme/app_design_tokens.dart';

void main() {
  test('spacing tokens follow the approved four-pixel scale', () {
    expect(AppSpacing.xs, 4);
    expect(AppSpacing.sm, 8);
    expect(AppSpacing.md, 12);
    expect(AppSpacing.lg, 16);
    expect(AppSpacing.xl, 20);
    expect(AppSpacing.xxl, 24);
    expect(AppSpacing.xxxl, 32);
    expect(AppSpacing.display, 40);
  });

  test('surface radii and elevation use approved shared values', () {
    expect(AppRadius.control, 8);
    expect(AppRadius.field, 12);
    expect(AppRadius.card, 16);
    expect(AppRadius.sheet, 24);
    expect(AppElevation.flat, 0);
    expect(AppElevation.card, 1);
    expect(AppElevation.interactive, 2);
    expect(AppElevation.modal, 4);
  });
}
