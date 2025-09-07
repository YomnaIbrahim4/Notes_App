import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_with_hive/cubits/notes_cubit/notes_cubit.dart';
import 'package:notes_with_hive/models/note_model.dart';
import 'package:notes_with_hive/screens/edit_note_screen.dart';

class NoteItemWidget extends StatelessWidget {
  final NoteModel model;
  const NoteItemWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => EditNoteScreen(note: model),)
        );
      },
      child: Card(
        margin: EdgeInsets.all(10),
        color: Colors.orange,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                  model.title,
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.black
                ),
                maxLines: 1,
              ),
              subtitle: Text(
                model.subTitle,
                style: TextStyle(
                  fontSize: 20,
                   color: Colors.black
              ),
                maxLines: 4,
              ),
              trailing: IconButton(
                onPressed: () {
                  model.delete();
                  BlocProvider.of<NotesCubit>(context).getAllNotes();
                },
                icon: Icon(Icons.delete,size: 30,),color: Colors.black,),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                model.date,
                style: TextStyle(
                  color: Colors.black
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
