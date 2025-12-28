import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notes_app/app_routes.dart';
import 'package:notes_app/data/local/db_helper.dart';
import 'package:notes_app/data/model/notes_modal.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget{

  @override
  State<StatefulWidget> createState() {
    return HomePageState();
  }
}

class HomePageState extends State<HomePage> {
  DbHelper? dbHelper;
  List<NotesModel> notes = [];
  DateFormat df = DateFormat.yMMMEd();
  @override
  void initState() {
    super.initState();
     context.read<NotesProvider>().fatchNotes();
  }



  @override
  Widget build(BuildContext context) {
    notes = context.watch<NotesProvider>().getAllNotes();
    return Scaffold(
      backgroundColor: Color(0xff252525),
      appBar: AppBar(
        backgroundColor: Color(0xff252525),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Notes", style: TextStyle(fontSize: 30, color: Colors.white)),
            Icon(Icons.search, color: Colors.white),
          ],
        ),
      ),
      body: notes.isNotEmpty ? Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: notes.length,

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: 4 / 5,
            crossAxisCount: 2,
          ),
          itemBuilder: (_, index) {
            return Padding(
              padding: const EdgeInsets.all(4.0),
              child: InkWell(
                onTap: () {

                  Navigator.pushNamed(
                    context,
                    AppRoutes.add_notes_page,
                    arguments:notes[index],
                  );
                },
                child: Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.primaries[Random().nextInt(Colors.primaries.length)],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (notes[index].title),
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,overflow: TextOverflow.ellipsis
                              ),
                              maxLines: 5,
                            ),
                            SizedBox(
                              height: 11,
                            ),
                            Text(
                              (notes[index].desc),
                              style: TextStyle(
                                  overflow: TextOverflow.ellipsis
                              ),
                              maxLines: 5,
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                df.format(DateTime.fromMillisecondsSinceEpoch(int.parse(notes[index].createAt.toString()))),
                                style: TextStyle(fontSize: 17),
                              ),
                            ),
                            IconButton(onPressed: ()async{
                               context.read<NotesProvider>().deleteNotes(id: notes[index].id!);

                            }, icon: Icon(Icons.delete,color: Colors.red,))
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ): Center(child: Text("No notes yet",style: TextStyle(fontSize: 17,color: Colors.white),),),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        foregroundColor: Colors.white,
        backgroundColor: Color(0xff252525),

        onPressed: ()async {
          Navigator.pushNamed(context, AppRoutes.add_notes_page);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
