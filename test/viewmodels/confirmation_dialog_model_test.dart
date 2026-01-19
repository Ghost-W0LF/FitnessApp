import 'package:flutter_test/flutter_test.dart';
import 'package:base_project/app/app.locator.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('ConfirmationDialogModel Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}
