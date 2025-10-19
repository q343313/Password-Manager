import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/bloc/encryptedbloc/encryptbloc.dart';
import 'package:pasman/bloc/passwordbloc/passwordbloc.dart';
import 'package:pasman/bloc/profilebloc/profilebloc.dart';
import 'package:pasman/bloc/thmebloc/themecubit.dart';
import 'package:pasman/config/appvallidation/appvallidation.dart';
import 'package:pasman/config/domain/appcolors.dart';
import 'package:pasman/config/route/routeName.dart';
import 'package:pasman/views/homeScreen/drawerScreen.dart';

import '../profileScreen/profileScreen.dart';
import 'homescreen.dart';


class EncryptedWidget extends StatefulWidget {
  EncryptedWidget({super.key});

  @override
  State<EncryptedWidget> createState() => _EncryptedWidgetState();
}

class _EncryptedWidgetState extends State<EncryptedWidget> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController platformcontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Ensure keyboard does not auto open
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).unfocus();
    });
  }

  @override
  void dispose() {
    passwordcontroller.dispose();
    platformcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;
    final imageSize = isTablet ? 220.0 : 160.0;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(), // tap outside closes keyboard
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 18),
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              SizedBox(height: 6),
              Image.asset("assets/images/pngegg.png", width: imageSize, height: imageSize),
              const SizedBox(height: 18),
              CustomTextField(
                label: "Platform",
                hint: "e.g. Facebook",
                controller: platformcontroller,
                validator: (value) => AppVallidations.othervallidation(value.toString()),
                onChanged: (value) {
                  context.read<EncryptBloc>().add(RemoveState());
                  context.read<EncryptBloc>().add(AddPlatform(platform: value));
                },
                preffixicon: const Icon(Icons.apps),
                // make sure autofocus is false in your CustomTextField
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: "Password",
                hint: "Enter password to encrypt",
                controller: passwordcontroller,
                validator: (value) => AppVallidations.othervallidation(value.toString()),
                onChanged: (value) => context.read<EncryptBloc>().add(AddPassword(password: value)),
                preffixicon: const Icon(Icons.lock),
                // make sure autofocus is false
              ),
              const SizedBox(height: 18),
              buildencrptedactionbutton(
                formkey: _formkey,
                platformcontroller: platformcontroller,
                passwordcontroller: passwordcontroller,
                context: context,
              ),
              const SizedBox(height: 18),
              BlocBuilder<EncryptBloc, EncryptState>(
                builder: (context, state) {
                  if (!state.visible) return const SizedBox.shrink();
                  return buildchangetext(state.encryptedpasword, context, true);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}