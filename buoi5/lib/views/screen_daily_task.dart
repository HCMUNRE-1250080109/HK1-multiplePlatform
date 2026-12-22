import 'package:flutter/material.dart';

import '../services/notification_services.dart';

class DailyTask {
  final int id;
  final String title;
  final TimeOfDay time;
  bool done;
  bool reminderOn;

  DailyTask({
    required this.id,
    required this.title,
    required this.time,
    this.done = false,
    this.reminderOn = true,
  });
}

String fmt(TimeOfDay t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

// ================= MÀN HÌNH DANH SÁCH =================
class DailyTaskScreen extends StatefulWidget {
  const DailyTaskScreen({super.key});

  @override
  State<DailyTaskScreen> createState() => _DailyTaskScreenState();
}

class _DailyTaskScreenState extends State<DailyTaskScreen> {
  final _noti = NotificationService();
  final List<DailyTask> _tasks = [];

  Future<void> _addTask() async {
    final task = await Navigator.push<DailyTask>(
      context,
      MaterialPageRoute(builder: (_) => const AddTaskScreen()),
    );
    if (task == null) return;

    setState(() => _tasks.add(task));
    await _safe(
      () => _noti.scheduleDaily(
        id: task.id,
        title: task.title,
        hour: task.time.hour,
        minute: task.time.minute,
      ),
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Đã đặt nhắc "${task.title}" lúc ${fmt(task.time)} mỗi ngày',
        ),
      ),
    );
  }

  Future<void> _toggleReminder(DailyTask t) async {
    setState(() => t.reminderOn = !t.reminderOn);
    if (t.reminderOn) {
      await _safe(
        () => _noti.scheduleDaily(
          id: t.id,
          title: t.title,
          hour: t.time.hour,
          minute: t.time.minute,
        ),
      );
    } else {
      await _safe(() => _noti.cancelReminder(t.id));
    }
  }

  Future<void> _safe(Future<void> Function() f) async {
    try {
      await f();
    } catch (e) {
      debugPrint('Notification error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nhiệm vụ mỗi ngày'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.calendar_today_outlined),
                const SizedBox(width: 8),
                const Text('Huỳnh Đại Lục 1250080109'),
                const SizedBox(width: 8),
                Image.asset(
                  'assets/images/sinhvien.jpg',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
        ],
      ),
      body: _tasks.isEmpty
          ? const Center(child: Text('Chưa có nhiệm vụ. Bấm + để thêm.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _tasks.length,
              itemBuilder: (context, i) {
                final t = _tasks[i];
                return Card(
                  child: ListTile(
                    leading: Checkbox(
                      value: t.done,
                      onChanged: (v) => setState(() => t.done = v ?? false),
                    ),
                    title: Text(
                      t.title,
                      style: TextStyle(
                        decoration: t.done ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text('Nhắc lúc ${fmt(t.time)}'),
                    trailing: IconButton(
                      icon: Icon(
                        t.reminderOn
                            ? Icons.notifications_active_outlined
                            : Icons.notifications_off_outlined,
                      ),
                      onPressed: () => _toggleReminder(t),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ================= MÀN HÌNH THÊM NHIỆM VỤ =================
class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleCtrl = TextEditingController();
  final _timeCtrl = TextEditingController();
  TimeOfDay? _time;

  Future<void> _pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (t != null) {
      setState(() {
        _time = t;
        _timeCtrl.text = fmt(t);
      });
    }
  }

  void _save() {
    if (_titleCtrl.text.trim().isEmpty || _time == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nhập tên nhiệm vụ và chọn giờ nhắc')),
      );
      return;
    }
    Navigator.pop(
      context,
      DailyTask(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000000),
        title: _titleCtrl.text.trim(),
        time: _time!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thêm nhiệm vụ mới')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Huỳnh Đại Lục 1250080109'),
            Image.asset(
              'assets/images/sinhvien.jpg',
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Tên nhiệm vụ',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _timeCtrl,
              readOnly: true,
              onTap: _pickTime,
              decoration: const InputDecoration(
                labelText: 'Giờ nhắc',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _save, child: const Text('Lưu nhiệm vụ')),
          ],
        ),
      ),
    );
  }
}
