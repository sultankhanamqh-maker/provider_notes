import 'package:notes_app/data/local/db_helper.dart';

class NotesModel {
  int? id;
  String title;
  String desc;
  String createAt;

  NotesModel({
    this.id,
    required this.title,
    required this.desc,
    required this.createAt,
  });


  factory NotesModel.fromMap(Map<String, dynamic> Map){
    return NotesModel(
      id: Map[DbHelper.column_note_id],
        title: Map[DbHelper.column_note_title],
        desc: Map[DbHelper.column_note_desc],
        createAt: Map[DbHelper.column_note_createAt]);
  }

  Map<String , dynamic> toMap(){
    return {
      DbHelper.column_note_title: title,
      DbHelper.column_note_desc: desc,
      DbHelper.column_note_createAt: createAt,
    };
  }
}
