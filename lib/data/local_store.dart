import 'package:shared_preferences/shared_preferences.dart';

class LocalStore {
  static const _key = 'splittrip_items';

  Future<String?> read() async => (await SharedPreferences.getInstance()).getString(_key);

  Future<void> write(String value) async {
    await (await SharedPreferences.getInstance()).setString(_key, value);
  }
}
