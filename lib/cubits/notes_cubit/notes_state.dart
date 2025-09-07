part of 'notes_cubit.dart';

@immutable
abstract class NotesState {}

final class NotesInitial extends NotesState {}
final class NotesSuccess extends NotesState {}

final class ThemeChanged extends NotesState {
  final ThemeMode themeMode;
  ThemeChanged(this.themeMode);
}