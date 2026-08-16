import 'package:chat_app/features/homepage/widgets/note_modal.dart';
import 'package:flutter/material.dart';

class MyFloatingActionButton extends StatelessWidget {
  const MyFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        showNoteModal(context);
      },
      icon: const Icon(Icons.add_rounded),
      label: const Text(
        'New Note',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }
}
