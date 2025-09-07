import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_with_hive/cubits/add_note_cubit/add_note_cubit.dart';
import 'package:notes_with_hive/models/note_model.dart';
import 'package:notes_with_hive/widgets/custom_button_widget.dart';
import 'package:notes_with_hive/widgets/custom_text_field.dart';
import 'package:intl/intl.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../cubits/notes_cubit/notes_cubit.dart';

class BottomSheetWidget extends StatelessWidget {
  //GlobalKey<FormState> formKey = GlobalKey();
  //String? title, subTitle;

  BottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddNoteCubit(),
      child: BlocConsumer<AddNoteCubit, AddNoteState>(
        listener: (context, state) {
          if(state is AddNoteFailure){
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Something went wrong')
                ));
          }
          if(state is AddNoteSuccess){
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          return ModalProgressHUD(
              inAsyncCall: state is AddNoteLoading,
              child: AddNoteForm()
          );
        },
      ),
    );
  }
}

class AddNoteForm extends StatefulWidget {

  AddNoteForm({super.key});

  @override
  State<AddNoteForm> createState() => _AddNoteFormState();
}

class _AddNoteFormState extends State<AddNoteForm> {
  GlobalKey<FormState> formKey = GlobalKey();

  String? title, subTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 10,right: 10,top: 10,
      bottom: MediaQuery.of(context).viewInsets.bottom //up to keyboard
      ),
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SizedBox(height: 20,),
              CustomTextField(
                hint: 'Title',
                onSaved: (value) => title = value,
              ),
              SizedBox(height: 20,),
              CustomTextField(
                hint: 'Write your note ....',
                onSaved: (value) => subTitle = value,
                maxLines: 6,
              ),
              SizedBox(height: 20,),
              CustomButtonWidget(onClick: () {
                if (formKey.currentState!.validate()) {
                  formKey.currentState!.save();
                  var dateNow = DateTime.now().toLocal();
                  var formattedDate = DateFormat('dd/MM/yyyy hh:mm a').format(dateNow);
                  //date format
                  NoteModel noteModel = NoteModel(
                      title: title!,
                      subTitle: subTitle!,
                      date: formattedDate,
                      color: Colors.orange.value);
                  BlocProvider.of<AddNoteCubit>(context).addNote(noteModel);
                  BlocProvider.of<NotesCubit>(context).getAllNotes();

                }
              },),
              SizedBox(height: 20,),

            ],
          ),
        ),
      ),
    );
  }
}

