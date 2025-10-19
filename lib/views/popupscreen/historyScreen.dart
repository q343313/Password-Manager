








import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pasman/bloc/passwordbloc/passwordbloc.dart';
import 'package:pasman/config/route/routeName.dart';
import 'package:pasman/views/popupscreen/favoriteScreen.dart';

import '../profileScreen/profileScreen.dart';

class Historyscreen extends StatefulWidget {
  const Historyscreen({super.key});

  @override
  State<Historyscreen> createState() => _HistoryscreenState();
}

class _HistoryscreenState extends State<Historyscreen> {
  final FocusNode focusNode = FocusNode();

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text("History"),
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, RouteNames.homescreen);
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // future: clear history action
            },
            icon: const Icon(Icons.delete_sweep_rounded),
            tooltip: "Clear All",
          ),
        ],
      ),
      body: Padding(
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
                          print(state.favoritelist);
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
















//
//
//
// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:pasman/bloc/passwordbloc/passwordbloc.dart';
// import 'package:pasman/config/route/routeName.dart';
// import 'package:pasman/views/profileScreen/profileScreen.dart';
//
// class Historyscreen extends StatefulWidget {
//   const Historyscreen({super.key});
//
//   @override
//   State<Historyscreen> createState() => _HistoryscreenState();
// }
//
// class _HistoryscreenState extends State<Historyscreen> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       FocusScope.of(context).unfocus();
//     });
//   }
//   @override
//   void dispose() {
//     focusNode.dispose(); // ✅ memory leak aur unwanted pin ka issue solve
//     super.dispose();
//   }
//
//   final FocusNode focusNode = FocusNode();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(onPressed: (){
//           Navigator.pushReplacementNamed(context, RouteNames.homescreen);
//         }, icon: Icon(Icons.arrow_back_sharp)),
//         title: Text("History"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 18.0),
//         child: Center(
//           child: Column(
//             children: [
//               CustomTextField(
//                 label: "Search",
//                 focusNode: focusNode,
//                 preffixicon: Icon(CupertinoIcons.search),
//                 onChanged: (value){
//                   context.read<PasswordBloc>().add(SearchValuePassword(search: value.toString()));
//                   if(value.isEmpty){
//                     focusNode.unfocus();
//                     WidgetsBinding.instance.addPostFrameCallback((_) {
//                       FocusScope.of(context).unfocus();
//                     });
//                   }
//                 },
//               ),
//               SizedBox(height: 20,),
//               Expanded(
//                 child: BlocBuilder<PasswordBloc,PasswordStates>(builder: (context,state){
//                   switch(state.passwordEnum){
//                     case GetDataEnum.loading:
//                       return Center(child: CupertinoActivityIndicator(color: Colors.blue,),);
//                     case GetDataEnum.initial:
//                     case GetDataEnum.success:
//                       if(state.encryptedpassword.isEmpty){
//                         return Center(child: Text("No History Exists",style: TextStyle(fontSize: 20,fontFamily: "medium")),);
//                       }else{
//                         return ListView.builder(itemCount: state.encryptedpassword.length,
//                         itemBuilder: (context,index){
//                           final password = state.encryptedpassword[index];
//                           return Dismissible(
//                             key: ValueKey(password.id.toString()),
//                             onDismissed: (valu){
//                               context.read<PasswordBloc>().add(DeletePassword(id: password.id!));
//                             },
//                             child: Card(
//                               color: Theme.of(context). brightness == Brightness.light
//                               ? Colors.grey.shade200
//                               : Colors.white12,
//                               child: ListTile(
//                                 leading: CircleAvatar(
//                                   backgroundColor: Colors.teal,
//                                   backgroundImage: AssetImage("assets/images/pngegg.png"),
//                                 ),
//                                 title: AutoSizeText(password.platform.toString(),style: TextStyle(
//                                   fontFamily: "medium",fontSize: 17
//                                 ),),
//                                 subtitle: Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Expanded(child: SingleChildScrollView(
//                                       scrollDirection: Axis.horizontal,
//                                       child: SelectableText(
//                                         password.encryptedPassword.toString(),
//                                         style: const TextStyle(
//                                           fontSize: 14,
//                                           fontFamily: "monospace",
//                                         ),
//                                       ),
//                                     )),
//                                     SizedBox(width: 5,),
//                                     IconButton(
//                                         onPressed: ()=>
//                                             Clipboard.setData(ClipboardData(text: password.encryptedPassword.toString()))
//                                         , icon: Icon(Icons.copy,color: Colors.teal,))
//                                   ],
//                                 ),
//                                 trailing: IconButton(
//                                   onPressed: () {
//                                     context.read<PasswordBloc>().add(AddToFavorite(id: password.id!));
//                                   },
//                                   icon: Icon(
//                                     password.favorite ? Icons.favorite : Icons.favorite_border,
//                                     color: password.favorite? Colors.red : Colors.grey,
//                                   ),
//                                 ),
//
//                               ),
//                             ),
//                           );
//                         },);
//                       }
//                   }
//                 }),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
