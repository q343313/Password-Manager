


import 'package:bloc/bloc.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:equatable/equatable.dart';
import 'package:pasman/bloc/passwordbloc/passwordbloc.dart';
import 'package:pasman/model/passwordmodels/passwordmodel.dart';
import 'package:pasman/repository/passwordrepository/passwordrepo.dart';

import '../../data/passworddatabase/passworddatabase.dart';

part 'encryptevent.dart';
part 'encryptstate.dart';

class EncryptBloc extends Bloc<EncryptEvent,EncryptState>{
  final PasswordDatabase passwordDatabase = PasswordDatabase.instance;
  final PasswordRepo passwordRepo;
  EncryptBloc(this.passwordRepo):super(EncryptState()){
on<EncryptPage>(_encryptpage);
on<DecryptPage>(_decryptpage);
on<AddPlatform>(_addplatform);
on<AddPassword>(_addpasswrd);
on<EncryptPassword>(_encryptpassword);
on<DecryptPassword>(_decryptpassword);
on<ResetStates>(_resetstate);
on<RemoveState>(_removestate);
on<RemoveDecrptState>(_removedecryptstate);
  }

  _encryptpage(EncryptPage event,Emitter<EncryptState>emit){
    emit(state.copyWith(pageEnum: PageEnum.encrypt));
  }

  _decryptpage(DecryptPage event,Emitter<EncryptState>emit){
    emit(state.copyWith(pageEnum: PageEnum.decrypt));
  }

  _addpasswrd(AddPassword event,Emitter<EncryptState>emit){
    emit(state.copyWith(password: event.password));
  }
  _addplatform(AddPlatform event,Emitter<EncryptState>emit){
    emit(state.copyWith(platform: event.platform));
  }

  _encryptpassword(EncryptPassword event,Emitter<EncryptState>emit)async{
    emit(state.copyWith(passwordEnum: PasswordEnum.loading));
    try {

      final encryptedpassword  = passwordRepo.encryptedPassword(state.password, encrypt.Key.fromUtf8(state.key));
      PasswordModel passwordModel = PasswordModel(platform: state.platform,
          encryptedPassword: encryptedpassword, iv: encryptedpassword.substring(0,16),
          createdAt: DateTime.now(),
        encrypted: 0
      );
     await passwordDatabase.addPassword(passwordModel);
      await Future.delayed(Duration(seconds: 3),);
      emit(state.copyWith(passwordEnum: PasswordEnum.success,visible: true,encryptedpasword: encryptedpassword));


    }catch(e){
      emit(state.copyWith(passwordEnum: PasswordEnum.failur));
    }
  }

  _decryptpassword(DecryptPassword event,Emitter<EncryptState>emit)async{
    emit(state.copyWith(decryptEnum: DecryptEnum.loading));
    try {

      final decrypteedpassword  = passwordRepo.decryptedPassword(state.password, encrypt.Key.fromUtf8(state.key));
      PasswordModel passwordModel = PasswordModel(platform: state.platform,
          encryptedPassword: decrypteedpassword, iv: "",
          createdAt: DateTime.now(),
          encrypted: 1
      );
      await passwordDatabase.addPassword(passwordModel);
      await Future.delayed(Duration(seconds: 3),);
      emit(state.copyWith(decryptEnum: DecryptEnum.success,decryptedpassword: decrypteedpassword,decrytpvisible: true));

    }catch(e){
      emit(state.copyWith(decryptEnum: DecryptEnum.failur));
    }
  }
_resetstate(ResetStates event,Emitter<EncryptState>emit){
    emit(state.copyWith(passwordEnum: PasswordEnum.initlal,platform: "",password: "",decryptEnum: DecryptEnum.initlal));
}

_removestate(RemoveState event,Emitter<EncryptState>emit){
    emit(state.copyWith(encryptedpasword: "",visible: false));
}

  _removedecryptstate(RemoveDecrptState event,Emitter<EncryptState>emit){
    emit(state.copyWith(decryptedpassword: "",decrytpvisible: false));
  }
}