




part of 'passwordbloc.dart';

enum GetDataEnum {loading,initial,success}
class PasswordStates extends Equatable{
  final List<PasswordModel>allpasswods;
  final List<PasswordModel> encryptedpassword;
  final List<PasswordModel>decryptedpassword;
  final List<PasswordModel>favoritelist;
  final int passid;
  final List<int> lisid;
  final bool exists;
 final GetDataEnum passwordEnum;
 PasswordStates({
    this.passwordEnum = GetDataEnum.initial,
   this.encryptedpassword = const [],
   this.decryptedpassword = const [],
   this.favoritelist = const [],
   this.allpasswods = const [],
   this.lisid = const [],
   this.passid = 0,
   this.exists = false
});

 PasswordStates copyWith({
   List<PasswordModel>?allpasswods,
    List<PasswordModel>? encryptedpassword,
    List<PasswordModel>?decryptedpassword,
    List<PasswordModel>?favoritelist,
   GetDataEnum?passwordEnum,
   List<int>?lisid,
   int ?passid,
   bool?exists
}){
   return PasswordStates(
     passwordEnum: passwordEnum??this.passwordEnum,
     favoritelist: favoritelist??this.favoritelist,
     encryptedpassword: encryptedpassword??this.encryptedpassword,
     decryptedpassword: decryptedpassword??this.decryptedpassword,
     allpasswods: allpasswods??this.allpasswods,
     passid: passid??this.passid,
     lisid: lisid??this.lisid,
     exists: exists??this.exists
   );
 }

  @override
  List<Object>get props => [allpasswods,encryptedpassword,decryptedpassword,passwordEnum,favoritelist,passid,lisid,exists];
}