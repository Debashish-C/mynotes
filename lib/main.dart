import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notes_app/core/theme/app_theme.dart';
import 'package:notes_app/features/notes/presentation/screens/add_edit_note_screen.dart';
import 'package:notes_app/features/notes/presentation/screens/home_screen.dart';
import 'package:notes_app/features/notes/domain/entities/note.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Notes App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/add-note': (context) => AddEditNoteScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/edit-note') {
          final note = settings.arguments as Note;
          return MaterialPageRoute(
            builder: (context) => AddEditNoteScreen(note: note),
          );
        }
        return null;
      },
    );
  }
}