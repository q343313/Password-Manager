

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:pasman/data/passworddatabase/passworddatabase.dart';
import 'package:pasman/model/passwordmodels/passwordmodel.dart';

part 'passwordevent.dart';
part 'passwordstates.dart';

class PasswordBloc extends Bloc<PasswordEvnet,PasswordStates>{
  final PasswordDatabase passwordDatabase = PasswordDatabase.instance;
   List<PasswordModel>getallpassword = [];
   List<PasswordModel>dynamiclist = [];
  PasswordBloc():super(PasswordStates()){
    on<GetAllPassword>(_getallpassword);
    on<SearchValuePassword>(_searchvalue);
    on<SearchDecrypeedPassword>(_searchdecrypt);
    on<AddToFavorite>(_addtofavorite);
    on<DeletePassword>(_deletepassword);
    on<SearchFavoritePassword>(_searchfavorite);
  }

  _getallpassword(GetAllPassword event,Emitter<PasswordStates>emit)async{
    emit(state.copyWith(passwordEnum: GetDataEnum.loading));
    try {

      getallpassword = await passwordDatabase.getPasswords();
      dynamiclist  = getallpassword;
      final encryptedlist = dynamiclist.where((e)=>e.encrypted == 0).toList();
      final decryptedlist = dynamiclist.where((e)=>e.encrypted == 1).toList();
      final favoritelist  = dynamiclist.where((e)=>e.favorite == true).toList();
      emit(state.copyWith(encryptedpassword: encryptedlist,decryptedpassword: decryptedlist,allpasswods: dynamiclist,favoritelist: favoritelist,passwordEnum: GetDataEnum.success));
    }catch(e){
    }
  }

  _searchvalue(SearchValuePassword event,Emitter<PasswordStates>emit){
    if(event.search.isEmpty){
      final encryptedlist = dynamiclist.where((e)=>e.encrypted == 0).toList();
      emit(state.copyWith(encryptedpassword: encryptedlist));
    }else{
      final newlist = state.encryptedpassword.where((e)=>e.platform.toString().toLowerCase().contains(event.search.toLowerCase())).toList();
      emit(state.copyWith(encryptedpassword: newlist));
    }
  }

  _searchfavorite(SearchFavoritePassword event,Emitter<PasswordStates>emit){
    if(event.search.isEmpty){
      final encryptedlist = dynamiclist.where((e)=>e.favorite == true).toList();
      emit(state.copyWith(favoritelist: encryptedlist));
    }else{
      final newlist = state.favoritelist.where((e)=>e.platform.toString().toLowerCase().contains(event.search.toLowerCase())).toList();
      emit(state.copyWith(favoritelist: newlist));
    }
  }

  _searchdecrypt(SearchDecrypeedPassword event,Emitter<PasswordStates>emit){
    if(event.search.isEmpty){
      final encryptedlist = dynamiclist.where((e)=>e.encrypted == 1).toList();
      emit(state.copyWith(decryptedpassword: encryptedlist));
    }else{
      final newlist = state.decryptedpassword.where((e)=>e.platform.toString().toLowerCase().contains(event.search.toLowerCase())).toList();
      emit(state.copyWith(decryptedpassword: newlist));
    }
  }

  // _addtofavorite(AddToFavorite event,Emitter<PasswordStates>emit)async{
  //   bool exists = state.favoritelist.any((e)=>e.id == event.id);
  //   print(exists);
  //   if(exists){
  //     await passwordDatabase.toggleFavorite(event.id, 0);
  //   }else{
  //     await passwordDatabase.toggleFavorite(event.id, 1);
  //   }
  //   getallpassword = await passwordDatabase.getPasswords();
  //   dynamiclist  = getallpassword;
  //   final encryptedlist = dynamiclist.where((e)=>e.encrypted == 0).toList();
  //   final decryptedlist = dynamiclist.where((e)=>e.encrypted == 1).toList();
  //   final favoritelist  = dynamiclist.where((e)=>e.favorite == 1).toList();
  //   emit(state.copyWith(encryptedpassword: encryptedlist,decryptedpassword: decryptedlist,allpasswods: dynamiclist,favoritelist: favoritelist,passwordEnum: GetDataEnum.success));
  // }
  _addtofavorite(AddToFavorite event, Emitter<PasswordStates> emit) async {
    // 🔄 In-memory toggle
    dynamiclist = dynamiclist.map((e) {
      if (e.id == event.id) {
        return PasswordModel(
          id: e.id,
          platform: e.platform,
          iv: e.iv,
          favorite: !e.favorite, // ✅ bool toggle
          encrypted: e.encrypted,
          createdAt: e.createdAt,
          encryptedPassword: e.encryptedPassword,
          updatedAt: DateTime.now(),
        );
      }
      return e;
    }).toList();

    // 🗄️ Save new favorite in DB
    final newFavorite = dynamiclist.firstWhere((e) => e.id == event.id).favorite;
    await passwordDatabase.toggleFavorite(event.id, newFavorite ? 1 : 0);

    // ♻️ Rebuild lists
    final encryptedlist = dynamiclist.where((e) => e.encrypted == 0).toList();
    final decryptedlist = dynamiclist.where((e) => e.encrypted == 1).toList();
    final favoritelist = dynamiclist.where((e) => e.favorite).toList();

    // 🚀 Emit new state
    emit(state.copyWith(
      encryptedpassword: encryptedlist,
      decryptedpassword: decryptedlist,
      allpasswods: dynamiclist,
      favoritelist: favoritelist,
      passwordEnum: GetDataEnum.success,
    ));
  }

  _deletepassword(DeletePassword event,Emitter<PasswordStates>emit)async{
    await passwordDatabase.deletePassword(event.id);
    getallpassword = await passwordDatabase.getPasswords();
    dynamiclist  = getallpassword;
    final encryptedlist = dynamiclist.where((e)=>e.encrypted == 0).toList();
    final decryptedlist = dynamiclist.where((e)=>e.encrypted == 1).toList();
    final favoritelist  = dynamiclist.where((e)=>e.favorite == true).toList();
    emit(state.copyWith(encryptedpassword: encryptedlist,decryptedpassword: decryptedlist,allpasswods: dynamiclist,favoritelist: favoritelist,passwordEnum: GetDataEnum.success));
  }

}