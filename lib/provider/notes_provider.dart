
import 'package:flutter/widgets.dart';
import 'package:notes_app/data/local/db_helper.dart';
import 'package:notes_app/data/model/notes_modal.dart';

class NotesProvider extends ChangeNotifier{

  DbHelper? dbHelper;

  NotesProvider({required this.dbHelper});

  List<NotesModel> _notes = [];

  List<NotesModel> getAllNotes()=> _notes;
  /// insert into table
  addNotes({required NotesModel newNotes})async{
    bool isAdded = await dbHelper!.insertDb(newNotes:newNotes);
    if(isAdded){
      fatchNotes();
      notifyListeners();
    }


  }
  /// get all notes
  fatchNotes()async{
    _notes = await dbHelper!.fatchData();
  }

  /// update note
  updateNotes({required String title,required String desc,required int id})async{
    bool isUpdated = await dbHelper!.updateDb(title: title, desc: desc, id: id);
    if(isUpdated){
      fatchNotes();
      notifyListeners();
    }
  }

  deleteNotes({required int id})async{
    bool isDeleted = await dbHelper!.deleteDb(id: id);
    if(isDeleted){
      fatchNotes();
      notifyListeners();
    }
  }
}
