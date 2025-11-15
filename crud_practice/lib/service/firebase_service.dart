import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final CollectionReference notes =
      FirebaseFirestore.instance.collection("notes");

  // CREATE
  Future<void> addNote(String name, String age) async {
    await notes.add({
      "name": name,
      "age": age,
      "createdAt": Timestamp.now(),
    });
  }

  // READ
  Stream<QuerySnapshot> readData() {
    return notes.orderBy("createdAt", descending: true).snapshots();
  }

  // UPDATE
  Future<void> updateNote(String id, String name, String age) async {
    await notes.doc(id).update({
      "name": name,
      "age": age,
    });
  }

  // DELETE
  Future<void> deleteNote(String id) async {
    await notes.doc(id).delete();
  }
}
