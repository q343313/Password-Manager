import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pasman/data/notificationdata/notificationdatabase.dart';
import 'package:pasman/provider/firebaserepo.dart';

class Notifiationscreens extends StatefulWidget {
  const Notifiationscreens({super.key});

  @override
  State<Notifiationscreens> createState() => _NotifiationscreensState();
}

class _NotifiationscreensState extends State<Notifiationscreens> {
  @override
  void initState() {
    super.initState();
    NotificationDatabase().DeleteLenght();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Consumer(builder: (context, ref, _) {
          final data = ref.watch(messageingdata);

          return data.when(
            data: (value) {
              final notifications = value.docs;
              if (notifications.isEmpty) {
                return Center(
                  child: AutoSizeText(
                    "No Notifications Yet",
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: "medium",
                      color: Colors.grey.shade600,
                    ),
                  ),
                );
              } else {
                return ListView.builder(
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    final message = notifications[index];
                    return Dismissible(
                      key: ValueKey(message.id.toString()),
                      onDismissed: (value) =>
                          NotificationDatabase().deleteNotification(message.id.toString()),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        color: Colors.red.shade400,
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        color: theme.brightness == Brightness.light
                            ? Colors.grey.shade100
                            : Colors.grey.shade900,
                        child: ListTile(
                          onTap: () => Navigator.pop(context),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          leading: CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.teal,
                            child: const Icon(
                              Icons.notifications_active,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          title: AutoSizeText(
                            message["title"].toString(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontFamily: "medium",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 6.0),
                            child: AutoSizeText(
                              message["body"],
                              style: const TextStyle(
                                fontSize: 14,
                                fontFamily: "regular",
                                color: Colors.grey,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AutoSizeText(
                                message["time"],
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontFamily: "regular",
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 14,
                                color: Colors.grey.shade400,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }
            },
            loading: () => const Center(child: CupertinoActivityIndicator(color: Colors.blue)),
            error: (error, _) => Center(child: Text(error.toString())),
          );
        }),
      ),
    );
  }
}
