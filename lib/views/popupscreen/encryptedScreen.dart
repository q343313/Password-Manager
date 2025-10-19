import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/views/popupscreen/favoriteScreen.dart';

import '../../bloc/passwordbloc/passwordbloc.dart';
import '../../config/route/routeName.dart';
import '../profileScreen/profileScreen.dart';

class Encryptedscreen extends StatefulWidget {
  const Encryptedscreen({super.key});

  @override
  State<Encryptedscreen> createState() => _EncryptedscreenState();
}

class _EncryptedscreenState extends State<Encryptedscreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).unfocus();
    });
  }
  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  final FocusNode focusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pushReplacementNamed(context, RouteNames.homescreen);
        }, icon: Icon(Icons.arrow_back_sharp)),
        title: Text("Encrypted"),
      ),
      body:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
        child: Column(
          children: [
            // 🔍 Modern Search Bar
            CustomTextField(
              label: "Search",
              focusNode: focusNode,
              preffixicon: Icon(CupertinoIcons.search),
              onChanged: (value){
                context.read<PasswordBloc>().add(SearchValuePassword(search: value.toString()));
                if(value.isEmpty){
                  focusNode.unfocus();
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    FocusScope.of(context).unfocus();
                  });
                }
              },
            ),
            const SizedBox(height: 20),

            // 📋 Password List
            Expanded(
              child: BlocBuilder<PasswordBloc, PasswordStates>(
                builder: (context, state) {
                  switch (state.passwordEnum) {
                    case GetDataEnum.loading:
                      return const Center(child: CupertinoActivityIndicator(color: Colors.blue));
                    case GetDataEnum.initial:
                    case GetDataEnum.success:
                      if (state.encryptedpassword.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.history_toggle_off, size: 60, color: Colors.grey.shade400),
                              const SizedBox(height: 10),
                              Text(
                                "No History Exists",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey.shade500,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      return ListView.separated(
                        itemCount: state.encryptedpassword.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final password = state.encryptedpassword[index];

                          return buildReusableWidget(password, context);
                        },
                      );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
