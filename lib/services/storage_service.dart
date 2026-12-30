
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/circular.dart';
class StorageService {
 static final instance=StorageService._(); StorageService._(); static Database? _db;
 Future<Database> get database async => _db ??= await openDatabase(join(await getDatabasesPath(),'aetheria_tracker.db'),version:1,onCreate:(db,v)async{
  await db.execute("CREATE TABLE circulars(circular_id TEXT PRIMARY KEY,org_name TEXT,category TEXT,source_url TEXT,last_verified TEXT,apply_deadline TEXT,admit_card_date TEXT,prelim_date TEXT,written_date TEXT,viva_date TEXT,status TEXT,user_roll TEXT,exam_center TEXT)");
  try{final s=await rootBundle.loadString('assets/circulars.json'); for(final e in jsonDecode(s) as List){await db.insert('circulars',CircularEntry.fromMap(Map<String,dynamic>.from(e)).toMap());}}catch(_){}
 });
 Future<int> insertCircular(CircularEntry e)async=>(await database).insert('circulars',e.toMap(),conflictAlgorithm:ConflictAlgorithm.replace);
 Future<List<CircularEntry>> fetchAllCirculars()async{final r=await (await database).query('circulars',orderBy:'apply_deadline ASC');return r.map(CircularEntry.fromMap).toList();}
 Future<int> deleteCircular(String id)async=>(await database).delete('circulars',where:'circular_id=?',whereArgs:[id]);
}
