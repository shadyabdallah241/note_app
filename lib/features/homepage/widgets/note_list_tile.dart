import 'package:chat_app/core/models/note.dart';
import 'package:flutter/material.dart';

class NoteListTile extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const NoteListTile({
    super.key,
    required this.note,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),

      onTap: onTap,

      // Note icon
      leading: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: colors.secondaryContainer,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.edit, size: 22, color: colors.onSecondaryContainer),
      ),

      // Note content
      title: Text(
        note.text,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w600,
          height: 1.3,
        ),
      ),

      subtitle: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Text(
          'Tap to edit',
          style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
      ),

      // Delete
      trailing: IconButton(
        onPressed: onDelete,
        tooltip: 'Delete note',
        style: IconButton.styleFrom(foregroundColor: colors.onSurfaceVariant),
        icon: const Icon(Icons.delete_outline_rounded),
      ),
    );
  }
}
