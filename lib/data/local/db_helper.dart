import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:notes_app/data/model/notes_modal.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();
  static DbHelper getInstance() => DbHelper._();
  Database? mdb;

  static const String note_table = "note";
  static const String column_note_id = "n_id";
  static const String column_note_title = "n_title";
  static const String column_note_desc = "n_desc";
  static const String column_note_createAt = "n_createAt";

  Future<Database> initDb() async {
    mdb ??= await openDb();
    return mdb!;
  }

  Future<Database> openDb() async {
    Directory appDir = await getApplicationDocumentsDirectory();

    String dir = join(appDir.path, "notesDb.db");

    return openDatabase(
      dir,
      version: 1,
      onCreate: (db, v) {
        db.execute(
          "create table $note_table($column_note_id integer primary key autoincrement,$column_note_title text,$column_note_desc text,n_createAt text)",
        );
      },
    );
  }

  Future<List<NotesModel>> fatchData()async{
    var db = await initDb();
    List<NotesModel> mNotes = [];

   List<Map<String, dynamic>> allNotes =  await db.query(note_table);

   for(int i =0;i<allNotes.length-1;i++){
     NotesModel eachNotes = NotesModel.fromMap(allNotes[i]);
     mNotes.add(eachNotes);
   }
    return mNotes;
  }

  Future<bool> insertDb({required NotesModel newNotes})async{
    var db = await initDb();
    int rowsEffected = await db.insert(note_table,
        newNotes.toMap());
    return rowsEffected>0;
  }

  Future<bool> updateDb({required String title,required String desc,required int id })async{
    var db = await initDb();
    int rowsEffected = await db.update(note_table, {
      column_note_title : title,
      column_note_desc : desc,
    },where: '$column_note_id = $id');
    return rowsEffected>0;
  }

  Future<bool> deleteDb({required int id})async{
    var db = await initDb();
    int deleted = await db.delete(note_table,where:'$column_note_id = $id');
    return deleted>0;
  }

}
