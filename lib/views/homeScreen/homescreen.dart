

import 'package:flutter/material.dart';
import '../../allpaths.dart';
import 'decryptedwidget.dart';
import 'encryptewidget.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  void initState() {
    super.initState();
    // keep logic same
    context.read<PasswordBloc>().add(GetAllPassword());
    context.read<ProfileBloc>().add(GetProfileData());
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   FocusScope.of(context).unfocus();
    // });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final adsProvider = Provider.of<AdsProvider?>(context, listen: false);
    adsProvider?.initializeBannerAd(); //
    adsProvider?.initializeInterialid();// Example
    adsProvider?.initialirzedrewaredd();
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final screenWidth = mq.size.width;
    final textScale = mq.textScaleFactor.clamp(1.0, 1.4);
    final isTablet = screenWidth >= 600;

    return  Scaffold(
        drawer: const Drawerscreen(),
        appBar: AppBar(
          elevation: 0.5,
          title: AutoSizeText(
            "Password Manager",
          ),
          centerTitle: true,
          actions: [
            buildnotificationButton(),
            buildPopup(context),
            const SizedBox(width: 12),
          ],
        ),
        body:  SafeArea(
            child: LayoutBuilder(builder: (context, constraints) {
              final horizontalPadding = isTablet ? 32.0 : 18.0;
              final contentMaxWidth = isTablet ? 760.0 : double.infinity;

              return Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: contentMaxWidth),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _buildHeroSection(context, textScale, isTablet),
                        const SizedBox(height: 0),
                        _buildStatsRow(context, isTablet),
                        const SizedBox(height: 8),
                        // Divider(height: 6,thickness: 5,),
                        SizedBox(height: 10,),
                        buildencryptdecrypt(),
                        const SizedBox(height: 18),
                        BlocBuilder<EncryptBloc, EncryptState>(
                          builder: (context, state) {
                            switch (state.pageEnum) {
                              case PageEnum.encrypt:
                                return EncryptedWidget().animate()
                                    .fade(duration: 500.ms)
                                    .scale(delay: 800.ms);
                              case PageEnum.decrypt:
                                return DecryptedWidget().animate()
                                .fade(duration: 500.ms)
                                .scale(delay: 800.ms);
                            }
                          },
                        ),

                        const SizedBox(height: 22),
                        _buildTipBanner(context).animate()
                            .fade(duration: 1000.ms)
                            .scale(delay: 1300.ms),
                        const SizedBox(height: 18),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        bottomNavigationBar: Consumer<AdsProvider>(
          builder: (context, ads, _) {
            if (ads.isbanneradloaded && ads.bannerAd != null) {
              return Container(
                alignment: Alignment.center,
                width: double.infinity,
                height: ads.bannerAd!.size.height.toDouble(),
                child: AdWidget(ad: ads.bannerAd!),
              );
            } else {
              return const SizedBox(height: 0);
            }
          },
        ),



    );
  }

  Widget _buildHeroSection(BuildContext context, double textScale, bool isTablet) {
    return Column(
      children: [
        // small decorative header card
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: isTablet ? 20 : 12, vertical: 12),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF00BFA6), Color(0xFF1565C0)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child:Row(
            children: [
              const Icon(Icons.night_shelter, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Expanded(   // 🔑 yeh zaroori hai
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      "Secure your credentials",
                      style: TextStyle(
                        fontSize: isTablet ? 20 : 16,
                        color: Colors.white,
                        fontFamily: "medium",
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis, // 🔑 agar text zyada ho
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "AES-GCM encryption • Local only (no cloud by default)",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: isTablet ? 12 : 10,
                        fontFamily: "regular",
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

        ),
        const SizedBox(height: 14),
      ],
    );
  }

  Widget _buildStatsRow(BuildContext context, bool isTablet) {
    // These are placeholder stats; you can replace with real data from blocs/repos.
    final stats = [
      {"label": "Total", "value": "0"},
      {"label": "Favorites", "value": "0"},
      {"label": "Encrypted", "value": "-"},
    ];

    if (isTablet) {
      return Row(
        children: stats
            .map((s) => Expanded(child: _buildStatCard(context, s["label"]!, s["value"]!)))
            .toList(),
      );
    } else {
      return Column(
        children: [
          BlocBuilder<PasswordBloc, PasswordStates>(
        builder: (context, state) {
          print(state.favoritelist);
          final newlist = state.allpasswods.where((e)=>e.favorite == 1).toString();
          return Row(
            children: [
              Expanded(child: _buildStatCard(context, stats[0]["label"]!, state.allpasswods.length.toString())),
              const SizedBox(width: 10),
              Expanded(child: _buildStatCard(context, stats[1]["label"]!,state.favoritelist.length.toString())),
              const SizedBox(width: 10),
              Expanded(child: _buildStatCard(context, stats[2]["label"]!, state.encryptedpassword.length.toString())),
            ],
          );
  },
),
        ],
      );
    }
  }

  Widget _buildStatCard(BuildContext context, String title, String value) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Theme.of(context).brightness == Brightness.light ? Colors.white : Colors.grey[850],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontFamily: "medium"),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipBanner(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Theme.of(context).brightness == Brightness.light
          ? Colors.grey.shade200
          : Colors.white12,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        child: Row(
          children: [
            const Icon(Icons.info_outline, color: Colors.teal),
            const SizedBox(width: 12),
            Expanded(
              child: AutoSizeText(
                "Tip: Use a strong master password and enable biometric unlock in Profile for quick access.",
                style: TextStyle(
                  fontFamily: "regular",
                  fontSize: 10,
                  color: Theme.of(context).brightness == Brightness.light ? Colors.black87 : Colors.white70,
                ),
              ),
            ),
             SizedBox(width: 8),
            Consumer<AdsProvider>(
              builder: (context,value,_)=>
              TextButton(
                onPressed: () {
                 if(value.isinterialads){
                   value.interstitialAd!.show();
                 }
                 Navigator.pushNamed(context, RouteNames.aboutapp);
                },
                child: const Text("Learn more",style: TextStyle(fontFamily: "medium"),),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildActivityList(BuildContext context) {
    // Placeholder list; you should populate with real activity from your app store/bloc
    final List<String> activities = [
      "Encrypted: Facebook",
      "Decrypted: Instagram",
      "Encrypted: Bank",
    ];

    return Column(
      children: activities
          .map((a) => Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: ListTile(
          leading: Container(
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.history, color: Colors.teal),
          ),
          title: Text(a, style: const TextStyle(fontFamily: "medium")),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ),
      ))
          .toList(),
    );
  }
}



Widget buildencryptdecrypt() {
  return BlocBuilder<EncryptBloc, EncryptState>(
    builder: (context, state) {
      return Container(
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.light ? Colors.grey.shade100 : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(6),
        child: Row(
          children: [
            buildsimplebutton(
              "Encrypt",
              state.pageEnum == PageEnum.encrypt ? Colors.teal : Colors.grey,
                  () => context.read<EncryptBloc>().add(EncryptPage()),
              context,
              state.pageEnum == PageEnum.encrypt ? Colors.white : Colors.black,
            ),
            const SizedBox(width: 6),
            buildsimplebutton(
              "Decrypt",
              state.pageEnum == PageEnum.decrypt ? Colors.teal : Colors.grey,
                  () => context.read<EncryptBloc>().add(DecryptPage()),
              context,
              state.pageEnum == PageEnum.decrypt ? Colors.white : Colors.black,
            ),
          ],
        ),
      );
    },
  );
}

Widget buildsimplebutton(String name, Color color, VoidCallback callback, BuildContext context, Color textcolor) {
  final isTablet = MediaQuery.of(context).size.width >= 600;
  return Expanded(
    child: SizedBox(
      height: isTablet ? 52 : 44,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 2,
        ),
        onPressed: callback,
        child: AutoSizeText(
          name,
          style: TextStyle(fontSize: isTablet ? 18 : 16, fontFamily: "medium", color: textcolor),
        ),
      ),
    ),
  );
}

Widget buildchangetext(String text, BuildContext context, bool encrypt) {
  return Card(
    elevation: 3,
    color: Theme.of(context).brightness == Brightness.light ? Colors.grey.shade100 : Colors.grey.shade800,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
    child: Padding(
      padding: const EdgeInsets.all(14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title with icon
          Row(
            children: [
              Icon(encrypt ? Icons.lock : Icons.lock_open, color: encrypt ? Colors.teal : Colors.orange, size: 18),
              const SizedBox(width: 8),
              Text(encrypt ? "Encrypted Password" : "Decrypted Password", style: const TextStyle(fontSize: 15, fontFamily: "medium")),
            ],
          ),
          const SizedBox(height: 10),

          // Text area (horizontal scroll + selectable)
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.light ? Colors.grey.shade200 : Colors.grey.shade900,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SelectableText(text, style: const TextStyle(fontSize: 13, fontFamily: "monospace")),
            ),
          ),

          const SizedBox(height: 10),

          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Consumer<AdsProvider>(
                builder:(context,value,_)=>
               TextButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: text));
                    if(value.isrewaredloaded){
                      value.rewardedAd!.show(onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {  });
                    }
                  },
                  icon: const Icon(Icons.copy, size: 18),
                  label: const Text("Copy"),
                ),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: () {
                  if (encrypt) {
                    context.read<EncryptBloc>().add(RemoveState());
                  } else {
                    context.read<EncryptBloc>().add(RemoveDecrptState());
                  }
                },
                icon: const Icon(Icons.delete, size: 18),
                label: const Text("Remove"),
                style: TextButton.styleFrom(foregroundColor: Colors.red),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget buildencrptedactionbutton({
  required GlobalKey<FormState> formkey,
  required TextEditingController passwordcontroller,
  required TextEditingController platformcontroller,
  required BuildContext context,
}) {
  return BlocListener<EncryptBloc, EncryptState>(
    listener: (context, state) {
      if (state.passwordEnum == PasswordEnum.success) {
        context.read<PasswordBloc>().add(GetAllPassword());
        WidgetsBinding.instance.addPostFrameCallback((_) {
          FocusScope.of(context).unfocus();
        });
        passwordcontroller.clear();
        platformcontroller.clear();
        context.read<EncryptBloc>().add(ResetStates());
      }
    },
    child: SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          if (formkey.currentState!.validate()) {
            context.read<EncryptBloc>().add(EncryptPassword());
          }
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          backgroundColor: Colors.teal,
        ),
        child: BlocBuilder<EncryptBloc, EncryptState>(builder: (context, state) {
          switch (state.passwordEnum) {
            case PasswordEnum.loading:
              return const CupertinoActivityIndicator(color: Colors.white);
            case PasswordEnum.initlal:
            case PasswordEnum.failur:
            case PasswordEnum.success:
              return const AutoSizeText("Encrypt", style: TextStyle(fontFamily: "medium", fontSize: 18, color: Colors.white));
          }
        }),
      ),
    ),
  );
}

Widget builddecryptedactionbutton({
  required GlobalKey<FormState> formkey,
  required TextEditingController passwordcontroller,
  required TextEditingController platformcontroller,
  required BuildContext context,
}) {
  return BlocListener<EncryptBloc, EncryptState>(
    listener: (context, state) {
      if (state.decryptEnum == DecryptEnum.success) {
        context.read<PasswordBloc>().add(GetAllPassword());
        WidgetsBinding.instance.addPostFrameCallback((_) {
          FocusScope.of(context).unfocus();
        });
        passwordcontroller.clear();
        platformcontroller.clear();
        context.read<EncryptBloc>().add(ResetStates());
      }
    },
    child: SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          if (formkey.currentState!.validate()) {
            context.read<EncryptBloc>().add(DecryptPassword());
          }
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          backgroundColor: Colors.teal,
        ),
        child: BlocBuilder<EncryptBloc, EncryptState>(builder: (context, state) {
          switch (state.decryptEnum) {
            case DecryptEnum.loading:
              return const CupertinoActivityIndicator(color: Colors.white);
            case DecryptEnum.initlal:
            case DecryptEnum.failur:
            case DecryptEnum.success:
              return const AutoSizeText("Decrypt", style: TextStyle(fontFamily: "medium", fontSize: 18, color: Colors.white));
          }
        }),
      ),
    ),
  );
}











