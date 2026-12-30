
enum NoticeStatus { ACTIVE, EXTENDED, STAYED, DONE }
class CircularEntry {
 final String circularId, orgName, category, sourceUrl;
 final DateTime lastVerified, applyDeadline;
 final DateTime? admitCardDate, prelimDate, writtenDate, vivaDate;
 final NoticeStatus status; final String? userRoll, examCenter;
 CircularEntry({required this.circularId,required this.orgName,required this.category,required this.sourceUrl,required this.lastVerified,required this.applyDeadline,this.admitCardDate,this.prelimDate,this.writtenDate,this.vivaDate,this.status=NoticeStatus.ACTIVE,this.userRoll,this.examCenter});
 Map<String,dynamic> toMap()=>{'circular_id':circularId,'org_name':orgName,'category':category,'source_url':sourceUrl,'last_verified':lastVerified.toIso8601String(),'apply_deadline':applyDeadline.toIso8601String(),'admit_card_date':admitCardDate?.toIso8601String(),'prelim_date':prelimDate?.toIso8601String(),'written_date':writtenDate?.toIso8601String(),'viva_date':vivaDate?.toIso8601String(),'status':status.name,'user_roll':userRoll,'exam_center':examCenter};
 factory CircularEntry.fromMap(Map<String,dynamic> m)=>CircularEntry(circularId:m['circular_id'],orgName:m['org_name'],category:m['category'],sourceUrl:m['source_url'],lastVerified:DateTime.parse(m['last_verified']),applyDeadline:DateTime.parse(m['apply_deadline']),admitCardDate:m['admit_card_date']!=null?DateTime.parse(m['admit_card_date']):null,prelimDate:m['prelim_date']!=null?DateTime.parse(m['prelim_date']):null,writtenDate:m['written_date']!=null?DateTime.parse(m['written_date']):null,vivaDate:m['viva_date']!=null?DateTime.parse(m['viva_date']):null,status:NoticeStatus.values.firstWhere((e)=>e.name==m['status'],orElse:()=>NoticeStatus.ACTIVE),userRoll:m['user_roll'],examCenter:m['exam_center']);
}
