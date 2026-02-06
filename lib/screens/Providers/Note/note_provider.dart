import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:note_app/main.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/utils/showmsg.dart';

class NoteProvider with ChangeNotifier {
  FirebaseFirestore db = FirebaseFirestore.instance;
  FirebaseAuth auth = FirebaseAuth.instance;
  List<NoteModel> notes = [];
  bool loading = false;

  void getNote() async {
    notes.clear();
    _setLoading(true);
    try {
      final result = await db.collection('notes')
       .where('user_id', isEqualTo: auth.currentUser!.uid)
       .get();
      for(var doc in result.docs){
        NoteModel note = NoteModel.fromMap(doc.data());
        notes.add(note);
      }
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    }finally{
      _setLoading(false);
    }
  }

  void addNote(String title, String desc) async {
    _setLoading(true);
    String Id = DateTime.now().millisecondsSinceEpoch.toString();
    try {
      NoteModel note = NoteModel(
        title,
        desc,
        Id,
        auth.currentUser!.uid,
        DateTime.now(),
      );
      await db.collection('notes').doc(Id).set(note.toMap());
      getNote();
      Navigator.pop(navigatorKey.currentContext!);
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  void updateNote(String title, String desc, String noteId) async {
    _setLoading(true);
    try {
      await db.collection('notes').doc(noteId).update({
        'title' : title,
        'desc' : desc
      });
      getNote();
      Navigator.pop(navigatorKey.currentContext!);
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  void deleteNote(NoteModel note) async {
    _setLoading(true);
    try {
      await db.collection('notes').doc(note.id).delete();
      getNote();
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  _setLoading(value) {
    loading = value;
    notifyListeners();
  }
}
