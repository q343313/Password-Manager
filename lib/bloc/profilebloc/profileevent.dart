

part of 'profilebloc.dart';


abstract class ProfileEvent extends Equatable{
  @override
  List<Object>get props => [];
}

class AddUserName extends ProfileEvent{
  final String username;
  AddUserName({required this.username});
  @override
  List<Object>get props => [username];
}

class AddName extends ProfileEvent{
  final String name;
  AddName({required this.name});
  @override
  List<Object>get props => [name];
}

class AddUserEmail extends ProfileEvent{
  final String email;
  AddUserEmail({required this.email});
  @override
  List<Object>get props => [email];
}

class AddUserPhone extends ProfileEvent{
  final String phone;
  AddUserPhone({required this.phone});
  @override
  List<Object>get props => [phone];
}

class AddUserImage extends ProfileEvent{
  final String image;
  AddUserImage({required this.image});
  @override
  List<Object>get props => [image];
}

class AddCountryCode extends ProfileEvent{
  final String countrycode;
  AddCountryCode({required this.countrycode});
  @override
  List<Object>get props => [countrycode];
}


class CreateProfile extends ProfileEvent{}
class ResetProfileStates extends ProfileEvent{}

class GetProfileData extends ProfileEvent{}
class UpdateProfileData extends ProfileEvent{}

class DeleteAccount extends ProfileEvent{}
