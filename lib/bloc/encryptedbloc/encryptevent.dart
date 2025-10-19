

part of 'encryptbloc.dart';

abstract class EncryptEvent extends Equatable{
  @override
  List<Object>get props =>[];
}

class AddPassword extends EncryptEvent{
  final String password;
  AddPassword({required this.password});
  @override
  List<Object>get props => [password];
}

class AddPlatform extends EncryptEvent{
  final String platform;
  AddPlatform({required this.platform});
  @override
  List<Object>get props => [platform];
}


class EncryptPassword extends EncryptEvent{}
class DecryptPassword extends EncryptEvent{}
class EncryptPage extends EncryptEvent{}
class DecryptPage extends EncryptEvent{}

class ResetStates extends EncryptEvent{}

class RemoveState extends EncryptEvent{}
class RemoveDecrptState extends EncryptEvent{}