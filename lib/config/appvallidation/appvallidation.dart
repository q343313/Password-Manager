


class AppVallidations {

  static emailvallidation(String email) {
    final validemail  = RegExp(  r"^[a-zA-Z0-9]+([._%+-]?[a-zA-Z0-9])*@[a-zA-Z0-9-]+(\.[a-zA-Z]{2,})+$");
    if(email == null || email.isEmpty){
      return "Please enter email";
    }else if(!validemail.hasMatch(email)){
      return "Please enter valid email";
    }
    return null;
  }

  static othervallidation(String username){
    if(username.isEmpty){
      return "Please enter username";
    }
    return null;
  }
}