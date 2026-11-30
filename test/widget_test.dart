import 'package:flutter_test/flutter_test.dart';

import 'package:khota_app/models/app_user.dart';

void main() {
  test('AppUser.initial returns the first letter of the name', () {
    const user = AppUser(
      uid: 'test-user',
      fullName: 'Reader',
      email: 'reader@example.com',
    );

    expect(user.initial, 'R');
  });

  test('copyWith updates the name and keeps the other details', () {
    const user = AppUser(
      uid: 'test-user',
      fullName: 'Reader',
      email: 'reader@example.com',
    );

    final updated = user.copyWith(fullName: 'Updated Reader');

    expect(updated.fullName, 'Updated Reader');
    expect(updated.uid, user.uid);
    expect(updated.email, user.email);
  });
}
