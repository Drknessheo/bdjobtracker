
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../models/circular.dart';
class NotificationService {
 static final instance=NotificationService._(); NotificationService._(); final _p=FlutterLocalNotificationsPlugin();
 Future<void> init()async{tz.initializeTimeZones();await _p.initialize(const InitializationSettings(android:AndroidInitializationSettings('@mipmap/ic_launcher')));final a=_p.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();await a?.requestNotificationsPermission();await a?.requestExactAlarmsPermission();}
 Future<void> scheduleFor(CircularEntry e)async{
  final events=<String,DateTime?>{'Apply deadline':e.applyDeadline,'Admit card':e.admitCardDate,'Prelim':e.prelimDate,'Written':e.writtenDate,'Viva':e.vivaDate};var i=0;
  for(final en in events.entries){if(en.value==null)continue;for(final h in [168,48,12]){final w=en.value!.subtract(Duration(hours:h));if(w.isAfter(DateTime.now())){await _p.zonedSchedule((e.circularId.hashCode.abs()%100000)*10+i++,'${en.key} in $h hours',e.orgName,tz.TZDateTime.from(w,tz.local),const NotificationDetails(android:AndroidNotificationDetails('aetheria_timeline','Timeline',importance:Importance.high,priority:Priority.high)),androidScheduleMode:AndroidScheduleMode.exactAllowWhileIdle,uiLocalNotificationDateInterpretation:UILocalNotificationDateInterpretation.absoluteTime);}}}
 }
}
