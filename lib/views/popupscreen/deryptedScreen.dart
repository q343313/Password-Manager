


import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/views/popupscreen/favoriteScreen.dart';

import '../../bloc/passwordbloc/passwordbloc.dart';
import '../../config/route/routeName.dart';
import '../profileScreen/profileScreen.dart';

class Deryptedscreen extends StatefulWidget {
  const Deryptedscreen({super.key});

  @override
  State<Deryptedscreen> createState() => _DeryptedscreenState();
}

class _DeryptedscreenState extends State<Deryptedscreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).unfocus();
    });
  }
  @override
  void dispose() {
    focusNode.dispose(); // ✅ memory leak aur unwanted pin ka issue solve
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
        title: Text("Decrypted"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Center(
          child: Column(
            children: [
              CustomTextField(
                label: "Search",
                focusNode: focusNode,
                preffixicon: Icon(CupertinoIcons.search),
                onChanged: (value){
                  context.read<PasswordBloc>().add(SearchDecrypeedPassword(search: value.toString()));
                  if(value.isEmpty){
                    focusNode.unfocus();
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      FocusScope.of(context).unfocus();
                    });
                  }
                },
              ),
              SizedBox(height: 20,),
              Expanded(
                child: BlocBuilder<PasswordBloc,PasswordStates>(builder: (context,state){
                  switch(state.passwordEnum){
                    case GetDataEnum.loading:
                      return Center(child: CupertinoActivityIndicator(color: Colors.blue,),);
                    case GetDataEnum.initial:
                    case GetDataEnum.success:
                      if(state.decryptedpassword.isEmpty){
                        return Center(child: Text("No History Exists",style: TextStyle(fontSize: 20,fontFamily: "medium"),),);
                      }else{
                        return ListView.builder(itemCount: state.decryptedpassword.length,
                          itemBuilder: (context,index){
                            final password = state.decryptedpassword[index];
                            return buildReusableWidget(password, context);
                          },);
                      }
                  }
                }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
