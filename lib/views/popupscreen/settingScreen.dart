import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/bloc/profilebloc/profilebloc.dart';
import 'package:pasman/config/domain/appcolors.dart';
import 'package:pasman/views/homeScreen/drawerScreen.dart';
import 'package:pasman/views/popupscreen/aboutAppScreen.dart';
import 'package:pasman/views/popupscreen/privacyPolicyScreen.dart';
import 'package:pasman/views/popupscreen/termAndCondition.dart';

import '../../bloc/thmebloc/themecubit.dart';
import '../../config/route/routeName.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).unfocus();
    });
  }
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pushReplacementNamed(context, RouteNames.homescreen);
        }, icon: Icon(Icons.arrow_back_sharp)),
        title: const Text("Settings"),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: "Logout",
            onPressed: () {
              deletedialog(context, "Logout Accout", "logout");
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Center(
          child: Column(
            children: [
              buildProfileWidget(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    buildSection("Theme"),
                    buildOptionTile("Change Theme", Icons.brightness_6, ()=>BlocProvider.of<ThemeCubit>(context).changeTheme()),
                    buildOptionTile("Light Theme", Icons.light_mode, ()=>BlocProvider.of<ThemeCubit>(context).lightTheme()),
                    buildOptionTile("Dark Theme", Icons.dark_mode, ()=>BlocProvider.of<ThemeCubit>(context).darkTheme()),

                    const SizedBox(height: 16),
                    buildSection("About"),
                    buildOptionTile("About App", Icons.info_outline, ()=>Navigator.pushNamed(context, RouteNames.aboutapp)),
                    buildOptionTile("Privacy Policy", Icons.privacy_tip_outlined,()=>Navigator.pushNamed(context, RouteNames.policy)),
                    buildOptionTile(
                        "Terms & Conditions", Icons.description_outlined,()=>Navigator.pushNamed(context, RouteNames.terms)),
                    const SizedBox(height: 16),
                    buildSection("Account"),
                    buildOptionTile("Update Account", Icons.edit_outlined, ()=>updateProfileDialog(context)),
                    buildOptionTile("Delete Account", Icons.delete_outline, ()=>deletedialog(context, "Delete Account","Delete")),
                    buildOptionTile("Logout", Icons.logout, ()=>deletedialog(context, "Logout Account","Logout")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


Widget buildProfileWidget(){
  return BlocBuilder<ProfileBloc, ProfileStates>(
    builder: (context, state) {
      final profile= state.profilemodel!;
      return Card(
        color: Theme.of(context).brightness == Brightness.light
            ? Colors.grey.shade200
            : Colors.white12,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        elevation: 2,
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: CircleAvatar(
            radius: 28,
            backgroundColor: Colors.teal.shade400,
            backgroundImage:profile.image.isNotEmpty? FileImage(File(profile.image.toString())):null,
            child:profile.image.isNotEmpty?null: Icon(
                Icons.person, size: 32, color: Colors.white),
          ),
          title:  Text(
            profile.name.toString(),
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,fontFamily: "medium"),
          ),
          subtitle:  Text(profile.email.toString(),style: TextStyle(
              fontFamily: "medium",fontSize: 12,color: Colors.blue
          ),),
          trailing: IconButton(
            icon: const Icon(Icons.edit, color: Colors.teal),
            onPressed: () {
              updateProfileDialog(context);
            },
          ),
        ),
      );
    },
  );
}