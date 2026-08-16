import 'package:chat_app/features/homepage/widgets/my_floating_action_button.dart';
import 'package:chat_app/features/homepage/notes.dart';
import 'package:chat_app/features/homepage/widgets/silver_app_bar.dart';
import 'package:flutter/material.dart';

class NotePage extends StatelessWidget {
  const NotePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      body: CustomScrollView(slivers: [SilverAppBar(), Notes()]),
      floatingActionButton: MyFloatingActionButton(),
    );
  }
}
