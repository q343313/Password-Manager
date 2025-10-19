

part of 'encryptbloc.dart';

enum PasswordEnum {loading,initlal,failur,success}
enum DecryptEnum {loading,initlal,failur,success}
enum PageEnum {encrypt,decrypt}
class EncryptState extends Equatable{
  final PageEnum pageEnum;
  final String password;
  final String platform;
  final String encryptedpasword;
  final String decryptedpassword;
  final PasswordEnum passwordEnum;
  final String key;
  final bool visible;
  final DecryptEnum decryptEnum;
  final bool decrytpvisible;
  EncryptState ({
    this.pageEnum = PageEnum.encrypt,
    this.passwordEnum = PasswordEnum.initlal,
    this.platform = "",
    this.password = "",
    this.key  = "my32lengthsupersecretnooneknows1",
    this.visible = false,
    this.decryptedpassword = "",
    this.encryptedpasword = "",
    this.decryptEnum = DecryptEnum.initlal,
    this.decrytpvisible = false
});
  EncryptState copyWith({
    PageEnum?pageEnum,
     String?password,
     String? platform,
     String ?encryptedpasword,
     String? decryptedpassword,
     PasswordEnum? passwordEnum,
     bool? visible,
    String?key,
    DecryptEnum?decryptEnum,
    bool?decrytpvisible

  }){
    return EncryptState(
      pageEnum: pageEnum??this.pageEnum,
      password: password??this.password,
      encryptedpasword: encryptedpasword??this.encryptedpasword,
      decryptedpassword: decryptedpassword??this.decryptedpassword,
      visible: visible??this.visible,
      passwordEnum: passwordEnum??this.passwordEnum,
      platform: platform??this.platform,
        key: key??this.key,
      decryptEnum: decryptEnum??this.  decryptEnum,
      decrytpvisible: decrytpvisible??this.decrytpvisible
    );
  }
  @override
  List<Object>get props => [pageEnum,passwordEnum,password,platform,encryptedpasword,decryptedpassword,visible,key,decryptEnum,decrytpvisible];
}