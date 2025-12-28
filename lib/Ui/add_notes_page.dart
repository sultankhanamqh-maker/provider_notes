import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/data/model/notes_modal.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:provider/provider.dart';

class AddNotesPage extends StatelessWidget {
  NotesModel? notes;
  bool isUpdate = false;
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    notes = ModalRoute.of(context)?.settings.arguments as NotesModel?;
    if (notes != null) {
      titleController.text = notes!.title;
      descController.text = notes!.desc;
      isUpdate = true;
    }
    return Scaffold(
      backgroundColor: Color(0xff252525),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey,
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      bool isSave = false;
                      if (isUpdate) {
                        await context.read<NotesProvider>().updateNotes(
                          title: titleController.text,
                          desc: descController.text,
                          id: notes!.id!,
                        );
                        isSave = true;
                      } else {
                        context.read<NotesProvider>().addNotes(
                          newNotes: NotesModel(
                            title: titleController.text,
                            desc: descController.text,
                            createAt: DateTime.now().millisecondsSinceEpoch.toString()
                          ),
                        );
                        isSave = true;
                      }
                      if (isSave) {
                        Navigator.pop(context);
                      }
                    },

                    child: Container(
                      width: 70,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey,
                      ),
                      child: Center(
                        child: Text(
                          "Save",
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              TextField(
                controller: titleController,
                cursorColor: Color(0xff949494),
                style: TextStyle(fontSize: 50, color: Color(0xff949494)),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Title",
                  hintStyle: TextStyle(fontSize: 50, color: Color(0xff949494)),
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: TextField(
                  controller: descController,
                  minLines: null,
                  maxLines: null,
                  expands: true,
                  cursorColor: Color(0xff949494),
                  style: TextStyle(fontSize: 20, color: Color(0xff949494)),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Type Something",
                    hintStyle: TextStyle(
                      fontSize: 20,
                      color: Color(0xff949494),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
