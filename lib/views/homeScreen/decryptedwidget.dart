
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/bloc/encryptedbloc/encryptbloc.dart';
import 'package:pasman/config/appvallidation/appvallidation.dart';

import '../profileScreen/profileScreen.dart';
import 'homescreen.dart';

class DecryptedWidget extends StatefulWidget {
  DecryptedWidget({super.key});

  @override
  State<DecryptedWidget> createState() => _DecryptedWidgetState();
}

class _DecryptedWidgetState extends State<DecryptedWidget> {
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
      onTap: ()=> FocusScope.of(context).unfocus(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 18),
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              Image.asset("assets/images/pngegg (15).png", width: imageSize, height: imageSize),
              const SizedBox(height: 18),
              CustomTextField(
                label: "Platform",
                hint: "e.g. Facebook",
                controller: platformcontroller,
                validator: (value) => AppVallidations.othervallidation(value.toString()),
                onChanged: (value) => context.read<EncryptBloc>().add(AddPlatform(platform: value)),
                preffixicon: const Icon(Icons.apps),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: "Password",
                hint: "Enter password to decrypt",
                controller: passwordcontroller,
                validator: (value) => AppVallidations.othervallidation(value.toString()),
                onChanged: (value) => context.read<EncryptBloc>().add(AddPassword(password: value)),
                preffixicon: const Icon(Icons.lock),
              ),
              const SizedBox(height: 18),
              builddecryptedactionbutton(
                formkey: _formkey,
                passwordcontroller: passwordcontroller,
                platformcontroller: platformcontroller,
                context: context,
              ),
              const SizedBox(height: 18),
              BlocBuilder<EncryptBloc, EncryptState>(
                builder: (context, state) {
                  if (!state.decrytpvisible) return const SizedBox.shrink();
                  return buildchangetext(state.decryptedpassword, context, false);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}