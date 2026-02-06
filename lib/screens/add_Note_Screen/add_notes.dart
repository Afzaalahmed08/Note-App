import 'package:flutter/material.dart';
import 'package:note_app/screens/Providers/Note/note_provider.dart';
import 'package:provider/provider.dart';

class AddNotescreen extends StatefulWidget {
  const AddNotescreen({super.key});

  @override
  State<AddNotescreen> createState() => _AddNotesState();
}

class _AddNotesState extends State<AddNotescreen> {
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Note',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFFfec933),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: .all(10),
          children: [
            TextFormField(
              controller: title,
              decoration: InputDecoration(
                hintText: 'Tile',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter note title';
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: desc,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Description',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter note discription';
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            Consumer<NoteProvider>(
              builder: (context, provider, child) {
                return provider.loading
                    ? Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFfec933),
                        ),
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            provider.addNote(title.text, desc.text);
                          }
                        },
                        child: Text(
                          'Save Note',
                          style: TextStyle(color: Colors.black),
                        ),
                      );
              },
            ),
          ],
        ),
      ),
    );
  }
}
