

import 'dart:convert';
import 'dart:typed_data';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:pasman/repository/passwordrepository/passwordservices.dart';

class PasswordRepo extends Passwordservices{
  @override
  String decryptedPassword(String password,encrypt.Key key) {
    final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.gcm));
    final combined = base64.decode(password);

    // Extract IV (first 16 bytes)
    final ivBytes = combined.sublist(0, 16);
    final cipherBytes = combined.sublist(16);

    final iv = encrypt.IV(ivBytes);
    final encrypted = encrypt.Encrypted(Uint8List.fromList(cipherBytes));

    return encrypter.decrypt(encrypted, iv: iv);
  }

  @override
  String encryptedPassword(String plain, encrypt.Key key) {
    final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.gcm));
    final iv = encrypt.IV.fromSecureRandom(16);

    final encrypted = encrypter.encrypt(plain, iv: iv);
    final combined = <int>[];
    combined.addAll(iv.bytes);
    combined.addAll(encrypted.bytes);
    return base64.encode(combined); // store this string in DB
  }

}

void main(){
  final PasswordRepo passwordRepo = PasswordRepo();
  print(passwordRepo.encryptedPassword("talha cri", encrypt.Key.fromUtf8("my32lengthsupersecretnooneknows1")));
  print(passwordRepo.decryptedPassword("MX0FdBpID5lpBLyMiklZDw+Ga6RCiMQnMM2kIMiKalM3hUGsVvm2uoQ=", encrypt.Key.fromUtf8("my32lengthsupersecretnooneknows1")));
  
}