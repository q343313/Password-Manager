

import 'package:encrypt/encrypt.dart' as encrypt;

abstract class Passwordservices {
String encryptedPassword(String password,encrypt.Key key);
String decryptedPassword(String password,encrypt.Key key);
}