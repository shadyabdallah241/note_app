import 'package:chat_app/core/models/note.dart';
import 'package:chat_app/features/homepage/cubit/note_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

class NoteCubit extends Cubit<NoteState> {
  NoteCubit() : super(NoteState(status: .initial));
  static late Isar isar;

  static Future<void> initialize() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open([NoteSchema], directory: dir.path);
  }

  Future<void> addNote(String textFromUser) async {
    final newNote = Note()..text = textFromUser;
    await isar.writeTxn(() => isar.notes.put(newNote));
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    emit(state.copyWith(status: .loading));
    List<Note> fetchedNotes = await isar.notes.where().findAll();

    emit(state.copyWith(status: .loaded, notes: fetchedNotes));
  }

  Future<void> updateNote(int id, String newText) async {
    final currentNote = await isar.notes.get(id);
    if (currentNote != null) {
      currentNote.text = newText;
      await isar.writeTxn(() => isar.notes.put(currentNote));
      await fetchNotes();
    }
  }

  Future<void> deleteNote(int id) async {
    await isar.writeTxn(() => isar.notes.delete(id));
    await fetchNotes();
  }
}
