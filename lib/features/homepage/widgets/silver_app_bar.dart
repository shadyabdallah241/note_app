import 'package:chat_app/features/homepage/cubit/note_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SilverAppBar extends StatelessWidget {
  const SilverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return SliverAppBar.large(
      title: Text(
        'Notes',
        style: textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.8,
        ),
      ),
      centerTitle: false,
      elevation: 0,
      actions: [
        IconButton.filledTonal(
          onPressed: () {
            context.read<NoteCubit>().fetchNotes();
          },
          tooltip: 'Refresh',
          icon: const Icon(Icons.refresh_rounded),
        ),
        const SizedBox(width: 12),
      ],
    );
  }
}
