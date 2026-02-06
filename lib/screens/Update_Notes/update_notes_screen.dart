import 'package:flutter/material.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/screens/Providers/Note/note_provider.dart';
import 'package:provider/provider.dart';

class UpdateNotesScreen extends StatefulWidget {
  final NoteModel note;
  const UpdateNotesScreen({super.key, required this.note});

  @override
  State<UpdateNotesScreen> createState() => _AddNotesState();
}

class _AddNotesState extends State<UpdateNotesScreen> {
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
   
@override
  void initState() {
    title.text = widget.note.title;
    desc.text = widget.note.desc;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Update Note',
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
                return provider.loading? Center(child: CircularProgressIndicator(),): 
                 ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFfec933),
                  ),
                  onPressed: () {
                    provider.updateNote(title.text, desc.text, widget.note.id);
                  },
                  child: Text('Update Note', style: TextStyle(color: Colors.black)),
                );
              }
            ),
          ],
        ),
      ),
    );
  }
}
