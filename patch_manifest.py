import pathlib
p=pathlib.Path("android/app/src/main/AndroidManifest.xml");s=p.read_text()
perms="    <uses-permission android:name=\"android.permission.POST_NOTIFICATIONS\"/>\n    <uses-permission android:name=\"android.permission.SCHEDULE_EXACT_ALARM\"/>\n    <uses-permission android:name=\"android.permission.RECEIVE_BOOT_COMPLETED\"/>\n"
if "POST_NOTIFICATIONS" not in s: s=s.replace("<application",perms+"    <application",1)
s=s.replace('android:label="bdjobtracker"','android:label="BD Job Tracker"')
p.write_text(s);print("Manifest patched")
