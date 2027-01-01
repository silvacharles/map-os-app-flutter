import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:mapos_app/core/storage/session_store.dart';

void main() {
  test('notificacoesAtivadas eh true por padrao', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final store = SessionStore.forTests(prefs, const FlutterSecureStorage());
    expect(store.notificacoesAtivadas, isTrue);
  });

  test('setNotificacoesAtivadas persiste falso e verdadeiro', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final store = SessionStore.forTests(prefs, const FlutterSecureStorage());
    await store.setNotificacoesAtivadas(false);
    expect(store.notificacoesAtivadas, isFalse);
    await store.setNotificacoesAtivadas(true);
    expect(store.notificacoesAtivadas, isTrue);
  });
}
