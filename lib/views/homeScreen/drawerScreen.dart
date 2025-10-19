import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/bloc/imagebloc/imagebloc.dart';
import 'package:pasman/bloc/profilebloc/profilebloc.dart';
import 'package:pasman/bloc/thmebloc/themecubit.dart';
import 'package:pasman/config/appvallidation/appvallidation.dart';
import 'package:pasman/config/components/imagewidget.dart';
import 'package:pasman/config/domain/appcolors.dart';
import 'package:pasman/config/route/routeName.dart';

import '../profileScreen/profileScreen.dart';

class Drawerscreen extends StatelessWidget {
  const Drawerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // 🔹 Gradient Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal, Colors.tealAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius:
                BorderRadius.vertical(bottom: Radius.circular(24)),
              ),
              child: BlocBuilder<ProfileBloc, ProfileStates>(
                builder: (context, states) {
                  final state = states.profilemodel!;
                  return Column(
                    children: [
                      // Profile Image with Picker
                      BlocListener<ImageBloc, ImageState>(
                        listener: (context, stat) {
                          if (stat.image != null &&
                              stat.image!.path.isNotEmpty) {
                            context.read<ProfileBloc>().add(
                                AddUserImage(image: stat.image!.path.toString()));
                            context.read<ProfileBloc>().add(GetProfileData());
                          }
                        },
                        child: BlocBuilder<ImageBloc, ImageState>(
                          builder: (context, stat) {
                            final image = stat.image;
                            return InkWell(
                              onTap: () => imagepickerwidget(context),
                              borderRadius: BorderRadius.circular(60),
                              child: image != null && image.path.isNotEmpty
                                  ? CustomImageWidget(image: image.path)
                                  : CustomImageWidget(image: state.image),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      AutoSizeText(
                        state.name.toString(),
                        style: const TextStyle(
                          fontFamily: "medium",
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                      AutoSizeText(
                        state.email.toString(),
                        style: const TextStyle(
                          fontFamily: "medium",
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () => updateProfileDialog(context),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 6),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: const BorderSide(color: Colors.white70)),
                        ),
                        icon: const Icon(Icons.edit, size: 18),
                        label: const Text(
                          "Edit Profile",
                          style: TextStyle(fontFamily: "medium"),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // 🔹 Drawer Body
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
    );
  }
}

/// 🔹 Section Heading
Widget buildSection(String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8, left: 4),
    child: Text(
      title,
      style: const TextStyle(
        fontFamily: "medium",
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Colors.teal,
      ),
    ),
  );
}

/// 🔹 Option Tile
Widget buildOptionTile(String title, IconData icon, VoidCallback onTap) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    elevation: 0,
    margin: const EdgeInsets.symmetric(vertical: 6),
    color: Colors.white12,
    child: ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Colors.teal),
      title: Text(
        title,
        style: const TextStyle(fontFamily: "medium", fontSize: 14),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
    ),
  );
}

/// 🔹 BottomSheet Update Profile
Future updateProfileDialog(BuildContext context) {
  final state = context.read<ProfileBloc>().state.profilemodel!;
  final nameController = TextEditingController(text: state.name);
  final usernameController = TextEditingController(text: state.username);
  final phoneController = TextEditingController(text: state.phone);

  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              height: 5,
              width: 50,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const Text(
              "Update Profile",
              style: TextStyle(
                fontSize: 20,
                fontFamily: "medium",
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),

            // Name
            CustomTextField(
              label: "Full Name",
              controller: nameController,
              preffixicon: const Icon(Icons.account_circle),
              onChanged: (val) =>
                  context.read<ProfileBloc>().add(AddName(name: val)),
              validator: (value) =>
                  AppVallidations.othervallidation(value.toString()),
            ),
            const SizedBox(height: 14),

            // Username
            CustomTextField(
              label: "Username",
              controller: usernameController,
              preffixicon: const Icon(Icons.person),
              onChanged: (val) =>
                  context.read<ProfileBloc>().add(AddUserName(username: val)),
              validator: (value) =>
                  AppVallidations.othervallidation(value.toString()),
            ),
            const SizedBox(height: 14),

            // Phone
            BlocBuilder<ProfileBloc, ProfileStates>(
              builder: (context, st) {
                return PhoneTextField(
                  controller: phoneController,
                  countrycode: state.countrycode,
                );
              },
            ),
            const SizedBox(height: 24),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      side: BorderSide(color: Colors.grey.shade400),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                          fontFamily: "medium",
                          fontSize: 15,
                          color: Colors.black87),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      elevation: 2,
                    ),
                    onPressed: () {
                      context.read<ProfileBloc>().add(UpdateProfileData());
                      context.read<ProfileBloc>().add(GetProfileData());
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Update",
                      style: TextStyle(
                          fontFamily: "medium",
                          fontSize: 15,
                          color: Colors.white),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      );
    },
  );
}

Future deletedialog(BuildContext context,String title,String buttonname){
  return showDialog(context: context, builder: (context){
    return AlertDialog(
      title:Text(title,style: TextStyle(fontSize: 20,fontFamily: "medium"),) ,
      content: Text(
        "if you want to delete account you need to create new account without account you cannot open the app",
        style: TextStyle(fontFamily: "regular"),
      ),
      actions: [
        TextButton(
          onPressed: ()=>Navigator.pop(context),
            child: Text("Cancel",style: TextStyle(fontFamily: "medium",fontSize: 15,color: Colors.blue),)),
        TextButton(
            onPressed: (){
              Navigator.pop(context);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ProfessionalProfileScreen()));
              context.read<ProfileBloc>().add(DeleteAccount());
            },
            child: Text(buttonname,style: TextStyle(fontFamily: "medium",fontSize: 15,color: Colors.red),))
      ],
    );
  });
}
