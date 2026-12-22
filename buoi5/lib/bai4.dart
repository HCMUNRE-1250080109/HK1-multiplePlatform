import 'package:flutter/material.dart';

import 'dart:math';

void main() {
  runApp(const VocabApp());
}

// --- DATA MODELS ---
class Vocab {
  final String word;
  final String meaning;
  Vocab(this.word, this.meaning);
}

class GlobalData {
  static List<Vocab> vocabs = [
    Vocab('subject', 'môn học'),
    Vocab('student', 'sinh viên'),
  ];
  static List<Vocab> reminders = [];
}

// --- MAIN APP ---
class VocabApp extends StatelessWidget {
  const VocabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ứng dụng học từ vựng',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainScreen(),
    );
  }
}

// --- MAIN SCREEN (Trang chính) ---
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _wordController = TextEditingController();
  final _meaningController = TextEditingController();

  void _saveVocab() {
    if (_wordController.text.isEmpty || _meaningController.text.isEmpty) return;

    final newVocab = Vocab(_wordController.text, _meaningController.text);
    setState(() {
      GlobalData.vocabs.add(newVocab);
      GlobalData.reminders.add(newVocab); // Add to reminders
    });

    // Hiện SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Đã lưu và lên lịch nhắc học từ sau 10 phút'),
        backgroundColor: Colors.black87,
        duration: Duration(seconds: 2),
      ),
    );

    // TODO: Tích hợp flutter_local_notifications ở đây để tạo scheduled notification thật

    _wordController.clear();
    _meaningController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ứng dụng học từ vựng',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      drawer: const AppDrawer(),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text('Huỳnh Đại Lục 1250080109'),
            Image.asset('assets/images/sinhvien.jpg', width: 100, height: 100),
            TextField(
              controller: _wordController,
              decoration: const InputDecoration(labelText: 'Từ'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _meaningController,
              decoration: const InputDecoration(labelText: 'Nghĩa'),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade100,
                foregroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: _saveVocab,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [const Text('Lưu & Nhắc học sau 10 phút')],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- DRAWER COMPONENT ---
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.blue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 30,
                  child: Icon(Icons.person, size: 40, color: Colors.blue),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Trợ lý học từ vựng',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Trang chính'),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const MainScreen()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('Học từ'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LearnScreen()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.checklist),
            title: const Text('Kiểm tra từ'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TestScreen()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('Lịch nhắc'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ReminderScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

// --- MÀN HÌNH HỌC TỪ (Learn Screen) ---
class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  int _currentIndex = 0;
  int _correctCount = 0;
  int _wrongCount = 0;
  final _answerController = TextEditingController();

  void _checkAnswer() {
    if (GlobalData.vocabs.isEmpty) return;

    String correctAnswer = GlobalData.vocabs[_currentIndex].meaning
        .toLowerCase()
        .trim();
    String userAnswer = _answerController.text.toLowerCase().trim();

    if (userAnswer == correctAnswer) {
      _correctCount++;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Chính xác!'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      _wrongCount++;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sai rồi!'), backgroundColor: Colors.red),
      );
      // Logic bội số của 3
      if (_wrongCount % 3 == 0) {
        // TODO: Trigger Notification
        print("Trigger Notification: Ôn tập lại từ vựng!");
      }
    }

    setState(() {
      _answerController.clear();
      if (_currentIndex < GlobalData.vocabs.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0; // Quay lại từ đầu hoặc thông báo hoàn thành
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (GlobalData.vocabs.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Ôn tập từ mới')),
        body: const Center(child: Text("Chưa có từ vựng!")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ôn tập từ mới',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Chip(
                  label: Text(
                    '$_correctCount từ',
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.green,
                ),
                Chip(
                  label: Text(
                    '$_wrongCount từ',
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Text(
                    GlobalData.vocabs[_currentIndex].word,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _answerController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: 'Nhập nghĩa tiếng Việt',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _checkAnswer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(120, 45),
                    ),
                    child: const Text(
                      'Check',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- MÀN HÌNH KIỂM TRA TỪ (Test Screen) ---
class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  int _currentIndex = 0;
  int _correctCount = 0;
  int _wrongCount = 0;
  late String _currentDisplayedMeaning;
  late bool _isMeaningCorrect;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _setupQuestion();
  }

  void _setupQuestion() {
    if (GlobalData.vocabs.isEmpty) return;

    Vocab currentVocab = GlobalData.vocabs[_currentIndex];
    // 50% cơ hội hiển thị nghĩa đúng hoặc nghĩa sai ngẫu nhiên
    _isMeaningCorrect = _random.nextBool();

    if (_isMeaningCorrect || GlobalData.vocabs.length == 1) {
      _currentDisplayedMeaning = currentVocab.meaning;
    } else {
      List<Vocab> otherVocabs = GlobalData.vocabs
          .where((v) => v != currentVocab)
          .toList();
      _currentDisplayedMeaning =
          otherVocabs[_random.nextInt(otherVocabs.length)].meaning;
    }
  }

  void _answer(bool userChoice) {
    if (userChoice == _isMeaningCorrect) {
      _correctCount++;
    } else {
      _wrongCount++;
    }

    if (_currentIndex < GlobalData.vocabs.length - 1) {
      setState(() {
        _currentIndex++;
        _setupQuestion();
      });
    } else {
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    int total = _correctCount + _wrongCount;
    double percent = total == 0 ? 0 : (_correctCount / total) * 100;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Center(child: Text('Kết thúc bài kiểm tra')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Tổng số câu: $total'),
            Text(
              '✔️ Đúng: $_correctCount',
              style: const TextStyle(color: Colors.green),
            ),
            Text(
              '❌ Sai: $_wrongCount',
              style: const TextStyle(color: Colors.red),
            ),
            Text('Tỷ lệ chính xác: ${percent.toStringAsFixed(1)}%'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentIndex = 0;
                _correctCount = 0;
                _wrongCount = 0;
                _setupQuestion();
              });
            },
            child: const Text('Làm lại'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Go back to Home
            },
            child: const Text('Thoát'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (GlobalData.vocabs.isEmpty)
      return const Scaffold(body: Center(child: Text("Chưa có từ vựng")));

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Trắc nghiệm Đúng / Sai',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(
                    'Đúng: $_correctCount',
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.green,
                ),
                Chip(
                  label: Text(
                    'Sai: $_wrongCount',
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.orange,
                ),
              ],
            ),
            Column(
              children: [
                Text(
                  GlobalData.vocabs[_currentIndex].word,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _currentDisplayedMeaning,
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _answer(true),
                  icon: const Icon(Icons.check, color: Colors.white),
                  label: const Text(
                    'Đúng',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(120, 45),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => _answer(false),
                  icon: const Icon(Icons.close, color: Colors.white),
                  label: const Text(
                    'Sai',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    minimumSize: const Size(120, 45),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// --- MÀN HÌNH LỊCH NHẮC (Reminder Screen) ---
class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lịch nhắc', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.builder(
        itemCount: GlobalData.reminders.length,
        itemBuilder: (context, index) {
          final vocab = GlobalData.reminders[index];
          return ListTile(
            leading: const Icon(Icons.alarm, color: Colors.grey),
            title: const Text('Ôn từ vựng mới!'),
            subtitle: Text('${vocab.word} - ${vocab.meaning}'),
            trailing: IconButton(
              icon: const Icon(Icons.cancel, color: Colors.red),
              onPressed: () {
                setState(() {
                  GlobalData.reminders.removeAt(index);
                  // TODO: Cancel scheduled notification id tương ứng
                });
              },
            ),
          );
        },
      ),
    );
  }
}
