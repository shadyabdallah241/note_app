import 'package:chat_app/features/homepage/cubit/note_cubit.dart';
import 'package:chat_app/features/homepage/note_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NoteCubit.initialize();
  runApp(BlocProvider(create: (context) => NoteCubit(), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 255, 118, 6),
        ),
      ),
      home: NotePage(),
    );
  }
}
