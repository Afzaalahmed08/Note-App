import 'package:flutter/material.dart';
import 'package:note_app/screens/Providers/Note/note_provider.dart';
import 'package:note_app/screens/Providers/auth/my_auth_provider.dart';
import 'package:note_app/utils/Routes_helper.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    Provider.of<NoteProvider>(context, listen: false).getNote();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Home',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFFfec933),
        actions: [
        IconButton(
          onPressed: () {
          showDialog(context: context, builder: (context) => AlertDialog(
          title: Text('LogOut'),
          content: Text('Are you sure?'),actions: [
            TextButton(onPressed: () {
              Navigator.pop(context);
            }, child: Text('No')),
            TextButton(onPressed: () {
              Navigator.pop(context);
              Provider.of<MyAuthProvider>(context, listen: false).logOut();
            }, child: Text('Yes'))
          ],
          ),);
        }, icon: Icon(Icons.logout_outlined))
        ],
      ),
      body:Consumer<NoteProvider>(
        builder: (context, provider, child) {
          return provider.loading? Center(child: CircularProgressIndicator(),):
          provider.notes.isEmpty? Center(child: Text('Empty'))
:
          ListView(
            children: [
             for(var note in provider.notes)
             ListTile(
              onTap: () {
                Navigator.pushNamed(context, RoutesHelper.updateNoteScreen, arguments: note);
              },
              title: Text(note.title),
              subtitle: Text(note.desc),
              trailing: IconButton(onPressed: () {
                provider.deleteNote(note);
              }, icon: Icon(Icons.delete,color: Colors.black,)),
              leading: Image.asset('assets/images/icon1.png',height: 55,),
             )
          ],
          );
        }
      ),
      floatingActionButton: 
      FloatingActionButton(
        backgroundColor: Color(0xFFfec933),
        foregroundColor: Colors.black,
        onPressed: () {
          Navigator.pushNamed(context,RoutesHelper.addnewNoteScreen);
        },child: Icon(Icons.add),
        ),
    );
  }
}