import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/photo_picker.dart';
import 'reminders_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    final due = state.dueDate;

    return PageBody(
      title: 'Profile',
      onBack: onBack,
      children: [
        Center(child: ProfileAvatar(path: state.photoPath, radius: 64)),
        Center(
          child: TextButton.icon(
            onPressed: () => _changePhoto(context),
            icon: const Icon(Icons.photo_camera_outlined),
            label: Text(state.photoPath == null ? 'Add photo' : 'Change photo'),
          ),
        ),
        Text(
          state.name,
          textAlign: TextAlign.center,
          style: text.headlineMedium,
        ),
        const SizedBox(height: 20),
        ListCard(
          icon: Icons.person_outline_rounded,
          iconColor: AppColors.teal,
          tint: const Color(0xFFD5F2EC),
          title: 'Name',
          subtitle: state.name,
          onTap: () => _editName(context),
        ),
        ListCard(
          icon: Icons.calendar_month_outlined,
          iconColor: AppColors.purple,
          tint: AppColors.lilac,
          title: 'Due date',
          subtitle: due == null
              ? 'Optional. Tap to add.'
              : '${MaterialLocalizations.of(context).formatMediumDate(due)}, '
                    '${due.year}\nWeek ${state.pregnancyWeek} • '
                    '${state.trimester}',
          onTap: () => _editDueDate(context),
        ),
        ListCard(
          icon: Icons.notifications_none_rounded,
          iconColor: const Color(0xFF85003F),
          tint: const Color(0xFFFFD3E2),
          title: 'Reminders',
          subtitle: 'Practice, appointments and messages',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const RemindersScreen()),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Your information is stored only on this phone. Uninstalling the app '
          'deletes it.',
          textAlign: TextAlign.center,
          style: text.bodySmall,
        ),
      ],
    );
  }

  Future<void> _changePhoto(BuildContext context) async {
    final state = AppScope.read(context);
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from gallery'),
              onTap: () => Navigator.pop(sheet, 'gallery'),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Take a photo'),
              onTap: () => Navigator.pop(sheet, 'camera'),
            ),
            if (state.photoPath != null)
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded),
                title: const Text('Remove photo'),
                onTap: () => Navigator.pop(sheet, 'remove'),
              ),
          ],
        ),
      ),
    );
    if (choice == null || !context.mounted) return;
    if (choice == 'remove') return state.setPhoto(null);
    final path = await pickProfilePhoto(
      context,
      choice == 'camera' ? ImageSource.camera : ImageSource.gallery,
    );
    if (path != null) await state.setPhoto(path);
  }

  Future<void> _editName(BuildContext context) async {
    final state = AppScope.read(context);
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _NameDialog(initial: state.name),
    );
    if (name != null) await state.setName(name);
  }

  Future<void> _editDueDate(BuildContext context) async {
    final state = AppScope.read(context);
    final now = DateTime.now();
    final first = DateTime(now.year, now.month, now.day - 21);
    final last = DateTime(now.year, now.month, now.day + 280);
    var initial = state.dueDate ?? DateTime(now.year, now.month, now.day + 140);
    if (initial.isBefore(first)) initial = first;
    if (initial.isAfter(last)) initial = last;
    final picked = await showDatePicker(
      context: context,
      helpText: 'Select your due date',
      initialDate: initial,
      firstDate: first,
      lastDate: last,
    );
    if (picked != null) await state.setDueDate(picked);
  }
}

class _NameDialog extends StatefulWidget {
  const _NameDialog({required this.initial});

  final String initial;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final name = _controller.text.trim();
    if (name.isNotEmpty) Navigator.pop(context, name);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Your name'),
    content: TextField(
      controller: _controller,
      autofocus: true,
      maxLength: 40,
      textCapitalization: TextCapitalization.words,
      onSubmitted: (_) => _save(),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      TextButton(onPressed: _save, child: const Text('Save')),
    ],
  );
}
