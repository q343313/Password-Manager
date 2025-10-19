


import 'package:bloc/bloc.dart';
import 'package:pasman/bloc/thmebloc/themestates.dart';

class ThemeCubit extends Cubit<ThemeStatess>{
  ThemeCubit():super(LightThemeStates());

  void lightTheme(){
    if(state is DarkThemeState){
      emit(LightThemeStates());
    }else{
      emit(LightThemeStates());
    }
  }

  void darkTheme(){
    if(state is LightThemeStates){
      emit(DarkThemeState());
    }else{
      emit(DarkThemeState());
    }
  }

  void changeTheme(){
    if(state is LightThemeStates){
      emit(DarkThemeState());
    }else{
      emit(LightThemeStates());
    }
  }
}