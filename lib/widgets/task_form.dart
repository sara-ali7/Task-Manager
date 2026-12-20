import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import 'app_messages.dart';

/// Reusable form shared by the Add and Edit task screens.
/// Pass [initialTask] to pre-fill the fields in edit mode.
class TaskForm extends StatefulWidget {
  final Task? initialTask;
  final String submitLabel;
  final String successMessage;
  final void Function(String title, String description, TimeOfDay? time)
      onSubmit;

  const TaskForm({
    super.key,
    this.initialTask,
    required this.submitLabel,
    required this.successMessage,
    required this.onSubmit,
  });

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  TimeOfDay? _time;

  @override
  void initState() {
    super.initState();
    final task = widget.initialTask;
    _time = task?.time;
    _titleController = TextEditingController(text: task?.title ?? '');
    _descriptionController =
        TextEditingController(text: task?.description ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String? _validateTitle(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'Title cannot be empty';
    if (text.length < 3) return 'Title must be at least 3 characters';
    if (text.length > 50) return 'Title must be 50 characters or less';
    return null;
  }

  String? _validateDescription(String? value) {
    if ((value ?? '').trim().length > 120) {
      return 'Description must be 120 characters or less';
    }
    return null;
  }

  bool get _isValid =>
      _validateTitle(_titleController.text) == null &&
      _validateDescription(_descriptionController.text) == null;

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time ?? TimeOfDay.now(),
    );
    if (picked != null && mounted) {
      setState(() => _time = picked);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    widget.onSubmit(
      _titleController.text.trim(),
      _descriptionController.text.trim(),
      _time,
    );
    showSuccessSnackBar(context, widget.successMessage);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _titleController,
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Title',
              hintText: 'e.g. Team meeting',
            ),
            onChanged: (_) => setState(() {}),
            validator: _validateTitle,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _descriptionController,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Description (optional)',
            ),
            onChanged: (_) => setState(() {}),
            validator: _validateDescription,
          ),
          const SizedBox(height: 16),
          InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: _pickTime,
            child: InputDecorator(
              isEmpty: _time == null,
              decoration: InputDecoration(
                labelText: 'Time (optional)',
                suffixIcon: _time == null
                    ? const Icon(Icons.access_time)
                    : IconButton(
                        tooltip: 'Clear time',
                        icon: const Icon(Icons.close),
                        onPressed: () => setState(() => _time = null),
                      ),
              ),
              child: Text(_time == null ? '' : formatTime(_time!)),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _isValid ? _submit : null,
            child: Text(widget.submitLabel),
          ),
        ],
      ),
    );
  }
}
