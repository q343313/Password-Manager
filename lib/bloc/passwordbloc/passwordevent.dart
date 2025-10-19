

part of 'passwordbloc.dart';

abstract class PasswordEvnet extends Equatable{
  @override
  List<Object>get props => [];
}

class GetAllPassword extends PasswordEvnet{}
class GetFavoriteList extends PasswordEvnet{}
class GetEncryptedList extends PasswordEvnet{}
class DecryptedList extends PasswordEvnet{}
class DeletePassword extends PasswordEvnet{
  final int id;
  DeletePassword({required this.id});
  @override
  List<Object>get props => [];
}
class AddToFavorite extends PasswordEvnet{
  final int id;
  AddToFavorite({required this.id});
  @override
  List<Object>get props => [id];
}

class SearchValuePassword extends PasswordEvnet{
  final String search;
  SearchValuePassword({required this.search});
  @override
  List<Object>get props => [search];
}

class SearchDecrypeedPassword extends PasswordEvnet{
  final String search;
  SearchDecrypeedPassword({required this.search});
  @override
  List<Object>get props => [search];
}

class SearchFavoritePassword extends PasswordEvnet{
  final String search;
  SearchFavoritePassword({required this.search});
  @override
  List<Object>get props => [search];
}


class GetExists extends PasswordEvnet{}

class DeleteListPassword extends PasswordEvnet{}

class AddToDeleteList extends PasswordEvnet{}