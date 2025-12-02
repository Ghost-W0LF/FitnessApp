import 'package:community_alarm/ui/user/views/login/model/login_data.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CacheStorageService {
  final String _fullName = "fullName";
  final String _email = "email";
  final String _id = "id";
  final String _token = "token";
  final String _isPublisher = "isPublisher";
  final String _isAuthor = "isAuthor";
  final String _isOrganizer = "isOrganizer";
  final String _true = "true";
  final String _false = "false";
  final String _hasRunBefore = "hasRunBefore";
  final String _fcmToken = "fcmToken";
  final _storage = const FlutterSecureStorage();

  Future<void> saveLoginResponse(LoginData response) async {
    await _storage.write(key: _fullName, value: response.fullName);
    await _storage.write(key: _email, value: response.email);
    await _storage.write(key: _token, value: response.token);
    await _storage.write(key: _id, value: response.id.toString());
    await _storage.write(
        key: _isAuthor, value: (response.isAuthor ?? false) ? _true : _false);
    await _storage.write(
        key: _isOrganizer,
        value: (response.isOrganizer ?? false) ? _true : _false);
    await _storage.write(
        key: _isPublisher,
        value: (response.isPublisher ?? false) ? _true : _false);
  }

  Future<LoginData> fetchSavedLoginResponse() async {
    return LoginData(
      fullName: await _storage.read(key: _fullName),
      email: await _storage.read(key: _email),
      token: await _storage.read(key: _token),
      id: int.tryParse(await _storage.read(key: _id) ?? "0"),
      isAuthor: await _storage.read(key: _isAuthor) == _true,
      isOrganizer: await _storage.read(key: _isOrganizer) == _true,
      isPublisher: await _storage.read(key: _isPublisher) == _true,
    );
  }

  Future<String?> getUserId() {
    return _storage.read(key: _id);
  }

  Future<String?> fetchToken() async {
    return await _storage.read(key: _token);
  }

  Future<String?> fetchFcmToken() async {
    return await _storage.read(key: _fcmToken);
  }

  Future<void> saveFcmToken(String token) async {
    await _storage.write(key: _fcmToken, value: token);
  }

  Future<void> deleteFcmToken() async {
    await _storage.delete(key: _fcmToken);
  }

  Future<bool> fetchHasRunBefore() async {
    return await _storage.read(key: _hasRunBefore) == "true";
  }

  Future<void> saveHasRunBefore() async {
    await _storage.write(key: _hasRunBefore, value: "true");
  }

  Future<void> deleteLoginResponse() async {
    await _storage.delete(key: _fullName);
    await _storage.delete(key: _email);
    await _storage.delete(key: _token);
    await _storage.delete(key: _id);
    await _storage.delete(key: _isOrganizer);
    await _storage.delete(key: _isAuthor);
    await _storage.delete(key: _isPublisher);
  }

  Future<void> clearSecureStorageOnReinstall() async {
    if (await _storage.read(key: _hasRunBefore) == null) {
      await _storage.deleteAll();
      await _storage.write(key: _hasRunBefore, value: "true");
      await saveDarkModeStatus(false);
    }
  }

  Future<void> saveDarkModeStatus(bool isDarkMode) async {
    await _storage.write(key: "isDarkMode", value: isDarkMode.toString());
  }

  Future<bool> isDarkMode() async {
    return await _storage.read(key: "isDarkMode") == "true";
  }

  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }
}
