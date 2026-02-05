import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:notes_app/features/notes/data/datasources/note_local_datasource.dart';
import 'package:notes_app/features/notes/data/repositories/note_repository_impl.dart';
import 'package:notes_app/features/notes/domain/entities/note.dart';
import 'package:notes_app/features/notes/domain/repositories/note_repository.dart';

final noteLocalDataSourceProvider = Provider<NoteLocalDataSource>((ref) {
  return NoteLocalDataSource();
});

final noteRepositoryProvider = Provider<NoteRepository>((ref) {
  final localDataSource = ref.read(noteLocalDataSourceProvider);
  return NoteRepositoryImpl(localDataSource: localDataSource);
});

final notesProvider = StateNotifierProvider<NotesNotifier, List<Note>>((ref) {
  final repository = ref.read(noteRepositoryProvider);
  return NotesNotifier(repository: repository);
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final filteredNotesProvider = Provider<List<Note>>((ref) {
  final notes = ref.watch(notesProvider);
  final searchQuery = ref.watch(searchQueryProvider);
  
  if (searchQuery.isEmpty) {
    return notes;
  }
  
  return notes.where((note) {
    return note.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
           note.content.toLowerCase().contains(searchQuery.toLowerCase());
  }).toList();
});

class NotesNotifier extends StateNotifier<List<Note>> {
  final NoteRepository repository;
  
  NotesNotifier({required this.repository}) : super([]) {
    loadNotes();
  }

  Future<void> loadNotes() async {
    final notes = await repository.getAllNotes();
    state = notes;
  }

  Future<void> addNote(String title, String content) async {
    final uuid = Uuid();
    final now = DateTime.now();
    
    final note = Note(
      id: uuid.v4(),
      title: title,
      content: content,
      createdAt: now,
      updatedAt: now,
    );
    
    await repository.createNote(note);
    await loadNotes();
  }

  Future<void> updateNote(Note note, String title, String content) async {
    final updatedNote = note.copyWith(
      title: title,
      content: content,
      updatedAt: DateTime.now(),
    );
    
    await repository.updateNote(updatedNote);
    await loadNotes();
  }

  Future<void> deleteNote(String id) async {
    await repository.deleteNote(id);
    await loadNotes();
  }

  Future<void> searchNotes(String query) async {
    if (query.isEmpty) {
      await loadNotes();
    } else {
      final notes = await repository.searchNotes(query);
      state = notes;
    }
  }
}