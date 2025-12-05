import 'package:get_storage/get_storage.dart';

class StorageService{
  final GetStorage _box = GetStorage();

  static const String _tokenKey='token';
  static const  String _userKey='user' ;
  Future<void> saveToken(String token ) async {
    await _box.write (_tokenKey,token);
  }
  String? getToken(){
    return _box.read(_tokenKey);

  }
  Future<void> clearToken() async {
    await _box.remove (_tokenKey);
  }
  Future<void> saveUser(Map<String, dynamic > userData) async {
    await _box.write (_userKey,userData);
  }
  Map<String , dynamic>?  getUser(){
    return _box.read(_userKey);
  }
  Future<void> clearUser() async {
    await _box.remove (_userKey);
  }
  Future<void> clearAll() async {
    await _box.erase ();
}



}