


import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pasman/bloc/imagebloc/imagebloc.dart';
import 'package:pasman/data/passworddatabase/passworddatabase.dart';
import 'package:pasman/model/profilemodel/profilemodel.dart';
import 'package:shared_preferences/shared_preferences.dart';
part 'profileevent.dart';
part 'profilestates.dart';

class ProfileBloc extends Bloc<ProfileEvent,ProfileStates>{
  ProfileBloc():super(ProfileStates()){

    on<AddCountryCode>(_addcountrycode);
    on<AddUserPhone>(_addphone);
    on<AddUserEmail>(_addemail);
    on<AddUserName>(_addusername);
    on<AddName>(_addname);
    on<CreateProfile>(_createprifle);
    on<ResetProfileStates>(_resetstate);
    on<GetProfileData>(_getprofiledata );
    on<UpdateProfileData>(_updateprofile);
    on<AddUserImage>(_addimage);
    on<DeleteAccount>(_deleteaccount);
  }

  _addname(AddName event,Emitter<ProfileStates>emit){
    emit(state.copyWith(name: event.name));
  }

  _addusername(AddUserName event,Emitter<ProfileStates>emit){
    emit(state.copyWith(username: event.username));
  }

  _addemail(AddUserEmail event,Emitter<ProfileStates>emit){
    emit(state.copyWith(email: event.email));
  }

  _addphone(AddUserPhone event,Emitter<ProfileStates>emit){
    emit(state.copyWith(phone: event.phone));
  }

  _addcountrycode(AddCountryCode event,Emitter<ProfileStates>emit){
    emit(state.copyWith(countrycode: event.countrycode));
  }

  _addimage(AddUserImage event,Emitter<ProfileStates>emit)async{
    var pref  = await SharedPreferences.getInstance();
    pref.setString("image", event.image);
    GetProfileData();
    emit(state.copyWith(userimage: event.image));
  }

  _createprifle(CreateProfile evnt,Emitter<ProfileStates>emit)async{
    emit(state.copyWith(profileEnum: ProfileEnum.loading));
    try {
      var pref = await SharedPreferences.getInstance();
      pref.setString("name", state.name);
      pref.setString("username", state.username);
      pref.setString("email", state.email);
      pref.setString("phone", state.phone);
      pref.setString("count", state.countrycode);
      pref.setString("image", state.userimage);
      await Future.delayed(Duration(seconds: 4),(){});
      emit(state.copyWith(profileEnum: ProfileEnum.success,));
    }catch(e){
      emit(state.copyWith(profileEnum: ProfileEnum.failure));
    }
  }

  _resetstate(ResetProfileStates evnt,Emitter<ProfileStates>emit){
    emit(state.copyWith(email: "",profileEnum: ProfileEnum.initial,userimage: "",username: "",phone: "",countrycode: "🇵🇰 +92"));
  }


  _getprofiledata (GetProfileData event,Emitter<ProfileStates>emit)async{
    var pred = await SharedPreferences.getInstance();
    final name =pred.getString("name").toString();
    final username =pred.getString("username").toString();
    final email =pred.getString("email").toString();
    final image =pred.getString("image").toString();
    final phone =pred.getString("phone").toString();
    final country =pred.getString("count").toString();
    final ProfileModel  model  = ProfileModel(
      name:name,
      username:username,
      email:email,
      phone:phone,
      countrycode:country,
      image:image
    );
    emit(state.copyWith(profilemodel:model));

  }

  _updateprofile(UpdateProfileData event,Emitter<ProfileStates>emit)async{
    var pref = await SharedPreferences.getInstance();
    final name =pref.getString("name");
    final username =pref.getString("username");
    final email =pref.getString("email");
    final image =pref.getString("image");
    final phone =pref.getString("phone");
    final country =pref.getString("count");
    final fname = state.name.isEmpty?name.toString():state.name;
    final fusername = state.username.isEmpty?username.toString():state.username;
    final femail = state.email.isEmpty?email.toString():state.email;
    final fphone = state.phone.isEmpty?phone.toString():state.phone;
    final fconunt = state.countrycode.isEmpty?country.toString():state.countrycode;

    pref.setString("name", fname);
    pref.setString("username", fusername);
    pref.setString("phone", fphone);
    pref.setString("count", fconunt);
    pref.setString("image", image.toString());
    GetProfileData();
  }

  _deleteaccount(DeleteAccount event,Emitter<ProfileStates>emit)async{

    var pref = await SharedPreferences.getInstance();
    pref.remove("email");
    pref.remove("name");
    pref.remove("username");
    pref.remove("image");
    ResetProfileStates();

  }

}