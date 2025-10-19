//
//










import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/bloc/profilebloc/profilebloc.dart';
import 'package:pasman/config/appvallidation/appvallidation.dart';
import 'package:pasman/config/route/routeName.dart';
import 'package:pasman/utils/utils.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';

import '../../config/domain/appcolors.dart';

class ProfessionalProfileScreen extends StatefulWidget {
  const ProfessionalProfileScreen({super.key});

  @override
  State<ProfessionalProfileScreen> createState() =>
      _ProfessionalProfileScreenState();
}

class _ProfessionalProfileScreenState extends State<ProfessionalProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 100,),
                // Profile Icon
                Center(child: buildProfileIcon(context)),
                SizedBox(height: 30),

                // Personal Info Section
                sectionHeader("Personal Info"),
                CustomTextField(
                  controller: nameController,
                  label: "Full Name",
                  preffixicon: Icon(Icons.person),
                  validator: (value) =>
                      AppVallidations.othervallidation(value.toString()),
                  onChanged: (value) =>
                      context.read<ProfileBloc>().add(AddName(name: value)),
                ),
                SizedBox(height: 12),
                CustomTextField(
                  controller: usernameController,
                  label: "Username",
                  preffixicon: Icon(Icons.account_circle_outlined),
                  validator: (value) =>
                      AppVallidations.othervallidation(value.toString()),
                  onChanged: (value) =>
                      context.read<ProfileBloc>().add(AddUserName(username: value)),
                ),
                SizedBox(height: 25),
                sectionHeader("Contact Info"),
                CustomTextField(
                  controller: emailController,
                  label: "Email",
                  preffixicon: Icon(Icons.email),
                  validator: (value) =>
                      AppVallidations.emailvallidation(value.toString()),
                  onChanged: (value) =>
                      context.read<ProfileBloc>().add(AddUserEmail(email: value)),
                ),
                SizedBox(height: 12),
                BlocBuilder<ProfileBloc, ProfileStates>(
                  builder: (context, state) {
                    return PhoneTextField(
                      controller: phoneController,
                      countrycode: state.countrycode,
                    );
                  },
                ),
                SizedBox(height: 30),

                // Save Button
                buildProfileActionButton(
                  context: context,
                  emailcontroller: emailController,
                  phonecontroller: phoneController,
                  usernamecontroller: usernameController,
                  namecontroller: nameController,
                  formkey: _formKey,
                ),
              ],
            ).animate()
                .fade(duration: 500.ms)
                .scale(delay: 800.ms),
          ),
        ),
      ),
    );
  }

  Widget sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey[600],
          fontFamily: "bold"
        ),
      ),
    );
  }

  Widget buildProfileIcon(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.teal.shade100,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          )
        ],
      ),
      padding: EdgeInsets.all(4),
      child: Icon(
        Icons.account_circle,
        size: 130,
        color: Colors.teal.shade700,
      ),
    );
  }
}

Widget buildProfileActionButton({
  required BuildContext context,
  required TextEditingController emailcontroller,
  required TextEditingController phonecontroller,
  required TextEditingController usernamecontroller,
  required TextEditingController namecontroller,
  required GlobalKey<FormState> formkey,
}) {
  return BlocListener<ProfileBloc, ProfileStates>(
    listener: (context, state) {
      if (state.profileEnum == ProfileEnum.success) {
        Navigator.pushReplacementNamed(context, RouteNames.homescreen);
        context.read<ProfileBloc>().add(ResetProfileStates());
        AppUtils.Customsnackbar(
          title: "Account Created",
          message: "User account created successfully",
          context: context,
          contentType: ContentType.success,
        );
        emailcontroller.clear();
        usernamecontroller.clear();
        namecontroller.clear();
        phonecontroller.clear();
      } else if (state.profileEnum == ProfileEnum.failure) {
        AppUtils.Customsnackbar(
          title: "Account Failed",
          message: "User account creation failed",
          context: context,
          contentType: ContentType.failure,
        );
        context.read<ProfileBloc>().add(ResetProfileStates());
        emailcontroller.clear();
        usernamecontroller.clear();
        namecontroller.clear();
        phonecontroller.clear();
      }
    },
    child: SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () {
          if (formkey.currentState!.validate()) {
            context.read<ProfileBloc>().add(CreateProfile());
          }
        },
        child: BlocBuilder<ProfileBloc, ProfileStates>(
          builder: (context, state) {
            switch (state.profileEnum) {
              case ProfileEnum.loading:
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AutoSizeText(
                      "Verifying",
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: "medium",
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 8),
                    CupertinoActivityIndicator(color: Colors.white,),
                  ],
                );
              case ProfileEnum.success:
              case ProfileEnum.failure:
              case ProfileEnum.initial:
                return AutoSizeText(
                  "Create",
                  style: TextStyle(
                    fontSize: 23,
                    fontFamily: "medium",
                    color: Colors.white,
                  ),
                );
            }
          },
        ).animate()
            .fade(duration: 1200.ms)
            .scale(delay: 1400.ms),
      ).animate()
          .fade(duration: 1000.ms)
          .scale(delay: 1300.ms),
    ),
  );
}





















//
// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:country_picker/country_picker.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:pasman/bloc/profilebloc/profilebloc.dart';
// import 'package:pasman/config/appvallidation/appvallidation.dart';
// import 'package:pasman/config/domain/appcolors.dart';
// import 'package:pasman/config/route/routeName.dart';
// import 'package:pasman/utils/utils.dart';
// import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
//
// class Profilescreen extends StatefulWidget {
//   const Profilescreen({super.key});
//
//   @override
//   State<Profilescreen> createState() => _ProfilescreenState();
// }
//
// class _ProfilescreenState extends State<Profilescreen> {
//   TextEditingController emailcontroller = TextEditingController();
//   TextEditingController usernamecontroller = TextEditingController();
//   TextEditingController namecontroller = TextEditingController();
//   TextEditingController phonecontroller = TextEditingController();
//   final formkey = GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 38.0),
//           child: Center(
//             child: Form(
//               key: formkey,
//               child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   builduserprofileicon(context),
//                   SizedBox(height: 20,),
//                   CustomTextField(label: "Name",
//                     validator: (value)=>AppVallidations.othervallidation(value.toString()),
//                   preffixicon: Icon(Icons.account_circle),
//                     onChanged: (value)=>context.read<ProfileBloc>().add(AddName(name: value)),
//                   ),
//                   SizedBox(height: 12,),
//                   CustomTextField(label: "UserName",
//                     validator: (value)=>AppVallidations.othervallidation(value.toString()),
//                     preffixicon: Icon(Icons.person),
//                     onChanged: (value)=>context.read<ProfileBloc>().add(AddUserName(username: value)),
//                   ),
//                   SizedBox(height: 12,),
//                   CustomTextField(
//                     label: "Email",
//                     validator: (value)=>AppVallidations.emailvallidation(value.toString()),
//                     preffixicon: Icon(Icons.email),
//                     controller: emailcontroller,
//                     onChanged: (value)=>context.read<ProfileBloc>().add(AddUserEmail(email: value)),
//                   ),
//                   SizedBox(height: 12,),
//                   BlocBuilder<ProfileBloc, ProfileStates>(
//                   builder: (context, state) {
//                     return PhoneTextField(controller: phonecontroller,countrycode: state.countrycode,);
//                   },
//                 ),
//                   SizedBox(height: 50,),
//                   buildprofileActiomButton(
//                       context: context,
//                       emailcontroller: emailcontroller,
//                       phonecontroller: phonecontroller,
//                       usernamecontroller: usernamecontroller,
//                       namecontroller: namecontroller,
//                       formkey: formkey
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
// Widget buildprofileActiomButton({
//   required BuildContext context,
//   required TextEditingController emailcontroller,
//   required TextEditingController phonecontroller,
//   required TextEditingController usernamecontroller,
//   required TextEditingController namecontroller,
//   required GlobalKey<FormState>formkey,
//
// }){
//   return BlocListener<ProfileBloc,ProfileStates>(listener: (context,state){
//     if(state.profileEnum == ProfileEnum.success){
//       Navigator.pushReplacementNamed(context, RouteNames.homescreen);
//       context.read<ProfileBloc>().add(ResetProfileStates());
//       AppUtils.Customsnackbar(title: "Account Created", message: "user account created succesfully", context: context, contentType: ContentType.success);
//       emailcontroller.clear();
//       usernamecontroller.clear();
//       namecontroller.clear();
//       phonecontroller.clear();
//     }else if(state.profileEnum == ProfileEnum.failure){
//       AppUtils.Customsnackbar(title: "Account Failed", message: "user account created failed", context: context, contentType: ContentType.failure);
//       context.read<ProfileBloc>().add(ResetProfileStates());
//       emailcontroller.clear();
//       usernamecontroller.clear();
//       namecontroller.clear();
//       phonecontroller.clear();
//     }
//   },
//   child: SizedBox(
//     width: double.infinity,
//     height: 50,
//     child: ElevatedButton(onPressed: (){
//       if(formkey.currentState!.validate()){
//         context.read<ProfileBloc>().add(CreateProfile());
//       }
//     }, child: BlocBuilder<ProfileBloc,ProfileStates>(
//         builder: (context,state){
//       switch(state.profileEnum){
//         case ProfileEnum.loading:
//           return Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               AutoSizeText("Verifying",style: TextStyle(fontSize: 20,fontFamily: "medium",color: Colors.white),),
//               SizedBox(width: 8,),
//               CupertinoActivityIndicator(color: Colors.white,)
//             ],
//           );
//         case ProfileEnum.success:
//         case ProfileEnum.failure:
//         case ProfileEnum.initial:
//        return AutoSizeText("Create",style: TextStyle(fontSize: 23,fontFamily: "medium",color: Colors.white),);
//       }
//     })),
//   ),);
// }


Widget builduserprofileicon(BuildContext context){
  return Icon(Icons.account_circle,size: 210,color: Theme.of(context).brightness == Brightness.dark
    ? AppColors.iconsdarkmode
    : AppColors.iconslightmode,);
}

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.onTap,
    this.validator,
    this.onChanged,
    this.hint,
    this.label,
    this.suffixicon,
    this.preffixicon,
    this.focusNode,
    this.controller,
    this.textInputType = TextInputType.text,
    this.obstracttext = false,
    
  });
  
  final TextEditingController?controller;
  final FocusNode?focusNode;
  final String ?label;
  final String?hint;
  final TextInputType textInputType;
  final bool obstracttext;
  final Icon?preffixicon;
  final IconButton?suffixicon;
  final Function(String)? onChanged;
 final String? Function(String?)? validator;
 final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(fontFamily: "medium"),
      controller: controller,
      focusNode: focusNode,
      obscureText:obstracttext ,
      onChanged: onChanged,
      validator: validator,
      onTap: onTap,
      autofocus: false,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: BorderSide(color: Colors.blue)
        ),
        enabledBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(17),
            borderSide: BorderSide(color: Colors.blue)
        ),
        prefixIcon: preffixicon,
        suffixIcon: suffixicon,
        label: Text(label??"",style: TextStyle(
            fontFamily: "semibold",fontSize: 15,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.hintdarkmode
                : AppColors.hintlightmode
        ),),
        hintStyle: TextStyle(
          fontFamily: "semibold",fontSize: 15,
          color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.hintdarkmode
              : AppColors.hintlightmode
        ),
        hintText: hint
      ),
    );
  }
}

class PhoneTextField extends StatelessWidget {
  const PhoneTextField({super.key,required this.controller,required this.countrycode});
  final TextEditingController controller;
  final String countrycode;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
            child: InkWell(
              onTap: (){
                showCountryPicker(context: context, onSelect: (value){
                  final code = "${value.flagEmoji} +${value.phoneCode}";
                  print(code);
                  context.read<ProfileBloc>().add(AddCountryCode(countrycode: code));
                });
              },
              child: Container(
                height: 50,
                        decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17),
              border: Border.all(
                color: Colors.blue,
              )
                        ),
                child: Center(
                  child: Text(countrycode,style: TextStyle(
                    fontFamily: "medium",fontSize: 15,color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.hintdarkmode
                      : AppColors.hintlightmode
                  ),),
                ),
                      ),
            )),
        Expanded(
          flex: 5,
            child: CustomTextField(label: "Phone",controller: controller,
            validator: (value)=>AppVallidations.othervallidation(value.toString()),
            onChanged: (value)=>context.read<ProfileBloc>().add(AddUserPhone(phone: value),
            ),))
      ],
    );
  }
}


