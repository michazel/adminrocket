import 'dart:math';
import 'dart:typed_data';
import 'package:adminrocket/core/injection/injection.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final storage = getIt<FlutterSecureStorage>();

Future<void> saveKey(Uint8List key) async {
  await storage.write(key: 'hive_key', value: key.join(','));
}

Future<Uint8List?> loadKey() async {
  final saved = await storage.read(key: 'hive_key');
  if (saved == null) return null;
  return Uint8List.fromList(saved.split(',').map(int.parse).toList());
}

Uint8List generateEncryptionKey() {
  final secureRandom = Random.secure(); 
  return Uint8List.fromList(
    List<int>.generate(32, (_) => secureRandom.nextInt(256)),
  );
}
