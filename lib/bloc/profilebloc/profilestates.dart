


part of 'profilebloc.dart';

enum ProfileEnum {loading,success,failure,initial}

class ProfileStates extends Equatable{

  final String username;
  final String name;
  final String phone;
  final String countrycode;
  final String userimage;
  final String email;
  final ProfileEnum profileEnum;

  final ProfileModel?profilemodel;
  const ProfileStates({
    this.profilemodel,
    this.profileEnum = ProfileEnum.initial,
    this.name = "",
    this.email = "",
    this.userimage = "",
    this.countrycode = "🇵🇰 +92",
    this.username = "",
    this.phone = ""
});

  ProfileStates copyWith({
     String?username,
     String ?name,
    ProfileModel?profilemodel,
     String ?phone,
     String? countrycode,
     String ?userimage,
     String ?email,
     ProfileEnum? profileEnum
}){
   return ProfileStates(
     email: email??this.email,
     phone: phone??this.phone,
     username: username??this.username,
     userimage: userimage??this.userimage,
     countrycode: countrycode??this.countrycode,
     profileEnum: profileEnum??this.profileEnum,
     name: name??this.name,
     profilemodel:profilemodel??this.profilemodel
   );
}

  @override
  List<Object?>get props => [name,userimage,username,phone,profileEnum,countrycode,email,profilemodel];
}