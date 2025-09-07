import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_with_hive/core/constants.dart';
import 'package:notes_with_hive/cubits/notes_cubit/notes_cubit.dart';
import 'package:notes_with_hive/models/note_model.dart';
import 'package:notes_with_hive/my_bloc_observer.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:notes_with_hive/screens/splash_screen.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(noteBoxKey);


  await Hive.openBox(themeBox);

  Bloc.observer = MyBlocObserver();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotesCubit(),
      child: BlocBuilder<NotesCubit, NotesState>(
        builder: (context, state) {
          final cubit = context.read<NotesCubit>();

          return MaterialApp(
            title: 'Flutter Demo',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              brightness: Brightness.light,
              appBarTheme: const AppBarTheme(
                titleTextStyle: TextStyle(
                  fontSize: 30,
                  color: Colors.orange,
                ),
                actionsIconTheme: IconThemeData(
                  color: Colors.orange,
                  size: 30,
                ),
              ),
              floatingActionButtonTheme: FloatingActionButtonThemeData(
                backgroundColor: Colors.black26
              )
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              appBarTheme: const AppBarTheme(
                titleTextStyle: TextStyle(
                  fontSize: 30,
                  color: Colors.orange,
                ),
                actionsIconTheme: IconThemeData(
                  color: Colors.orange,
                  size: 30,
                ),
              ),
                floatingActionButtonTheme: FloatingActionButtonThemeData(
                    backgroundColor: Colors.white54
                )
            ),
            themeMode: cubit.themeMode,
            home: const SplashScreen()
          );
        },
      ),
    );
  }
}
