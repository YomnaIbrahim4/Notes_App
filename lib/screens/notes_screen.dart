import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_with_hive/cubits/notes_cubit/notes_cubit.dart';
import 'package:notes_with_hive/widgets/bottom_sheet_widget.dart';
import 'package:notes_with_hive/widgets/note_listview_widget.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  bool isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotesCubit>();

    return Scaffold(
      appBar: AppBar(
        title: isSearching
            ? TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: "Search notes...",
            border: InputBorder.none,
          ),
          onChanged: (value) {
            cubit.searchNotes(value);
          },
        )
            : Center(
          child: Text("Mind Sparks"),
        ),
        actions: [

          IconButton(
            icon: Icon(isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
                if (!isSearching) {
                  _searchController.clear();
                  cubit.searchNotes("");
                }
              });
            },
          ),
          BlocBuilder<NotesCubit, NotesState>(
            builder: (context, state) {
              return IconButton(
                onPressed: () {
                  cubit.toggleTheme();
                },
                icon: Icon(
                  cubit.themeMode == ThemeMode.light
                      ? Icons.dark_mode
                      : Icons.light_mode,
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => BottomSheetWidget(),
          );
        },
        child: Icon(Icons.add, color: Colors.black),
      ),
      body: NoteListviewWidget(),
    );
  }
}

