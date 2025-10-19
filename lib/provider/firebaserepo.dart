


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pasman/data/notificationdata/notificationdatabase.dart';

final firebasedata = StreamProvider((ref){
  return NotificationDatabase().colllection2.snapshots();
});

final messageingdata = StreamProvider((ref){
  return NotificationDatabase().colllection.snapshots();
});