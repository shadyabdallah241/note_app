import 'package:chat_app/features/homepage/cubit/note_cubit.dart';
import 'package:chat_app/features/homepage/cubit/note_state.dart';
import 'package:chat_app/features/homepage/widgets/note_list_tile.dart';
import 'package:chat_app/features/homepage/widgets/note_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Notes extends StatelessWidget {
  const Notes({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    return BlocBuilder<NoteCubit, NoteState>(
      builder: (context, state) {
        // Loading
        if (state.status == NoteStatus.loading) {
          return const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator.adaptive()),
          );
        }

        // Error
        if (state.status == NoteStatus.error) {
          return SliverFillRemaining(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        color: colors.errorContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.error_outline_rounded,
                        size: 44,
                        color: colors.onErrorContainer,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      'Something went wrong',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      state.message.toString(),
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: 24),

                    FilledButton.icon(
                      onPressed: () {
                        context.read<NoteCubit>().fetchNotes();
                      },
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // Empty
        if (state.notes.isEmpty) {
          return SliverFillRemaining(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.note_add_rounded,
                        size: 42,
                        color: colors.onPrimaryContainer,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      'No notes yet',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Capture your thoughts and ideas here.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: 24),

                    FilledButton.icon(
                      onPressed: () => showNoteModal(context),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Create a note'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // Notes list
        return SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
          sliver: SliverList.separated(
            itemCount: state.notes.length,
            separatorBuilder: (_, _) {
              return Divider(height: 1, color: colors.outlineVariant);
            },
            itemBuilder: (context, index) {
              final note = state.notes[index];

              return Dismissible(
                key: ValueKey(note.id),
                direction: DismissDirection.endToStart,

                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 24),
                  color: colors.errorContainer,
                  child: Icon(
                    Icons.delete_outline_rounded,
                    color: colors.onErrorContainer,
                  ),
                ),

                onDismissed: (direction) {
                  context.read<NoteCubit>().deleteNote(note.id);
                },

                child: NoteListTile(
                  note: note,
                  onTap: () {
                    showNoteModal(context, existingNote: note);
                  },
                  onDelete: () {
                    context.read<NoteCubit>().deleteNote(note.id);
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
