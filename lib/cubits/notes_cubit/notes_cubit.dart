import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_with_hive/models/note_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../core/constants.dart';
part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(NotesInitial()) {
    loadTheme();
  }

  List<NoteModel>? notes;
  ThemeMode themeMode = ThemeMode.dark; // default
  List<NoteModel>? searchResults;

  getAllNotes() async {
    var notesBox = Hive.box<NoteModel>(noteBoxKey);
    notes = notesBox.values.toList();
    searchResults = notes;
    emit(NotesSuccess());
  }

  void searchNotes(String query) {
    if (query.isEmpty) {
      searchResults = notes;
    } else {
      searchResults = notes
          ?.where((note) =>
          note.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    emit(NotesSuccess());
  }

  void toggleTheme() {
    if (themeMode == ThemeMode.light) {
      themeMode = ThemeMode.dark;
    } else {
      themeMode = ThemeMode.light;
    }


    var settingsBox = Hive.box(themeBox);
    settingsBox.put('theme', themeMode == ThemeMode.dark ? 'dark' : 'light');

    emit(ThemeChanged(themeMode));
  }

  void loadTheme() {
    var settingsBox = Hive.box(themeBox);
    String? savedTheme = settingsBox.get('theme');

    if (savedTheme == 'light') {
      themeMode = ThemeMode.light;
    } else {
      themeMode = ThemeMode.dark;
    }

    emit(ThemeChanged(themeMode));
  }
}

