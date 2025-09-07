import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/notes_cubit/notes_cubit.dart';
import '../models/note_model.dart';
import 'note_item_widget.dart';

class NoteListviewWidget extends StatefulWidget {
  const NoteListviewWidget({super.key});

  @override
  State<NoteListviewWidget> createState() => _NoteListviewWidgetState();
}

class _NoteListviewWidgetState extends State<NoteListviewWidget> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<NotesCubit>(context).getAllNotes();
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotesState>(
      builder: (context, state) {
        final cubit = BlocProvider.of<NotesCubit>(context);
        List<NoteModel> notes = cubit.searchResults ?? [];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: notes.isEmpty
              ? Center(child: Text("No notes found"))
              : ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              return NoteItemWidget(model: notes[index]);
            },
          ),
        );
      },
    );
  }

}
