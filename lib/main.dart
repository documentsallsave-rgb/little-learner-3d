
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() => runApp(const LittleLearnerApp());

const purple = Color(0xFF6557D9);
const ink = Color(0xFF28234A);
final FlutterTts learnerTts = FlutterTts();

Future<void> speakLearning(
  String text, {
  required bool bengali,
}) async {
  try {
    await learnerTts.stop();
    await learnerTts.setLanguage(bengali ? 'bn-IN' : 'en-US');
    await learnerTts.setSpeechRate(0.42);
    await learnerTts.setPitch(1.08);
    await learnerTts.speak(text);
  } catch (_) {}
}

String tr(bool bn, String en, String bengali) =>
    bn ? bengali : en;

class LittleLearnerApp extends StatefulWidget {
  const LittleLearnerApp({super.key});

  @override
  State<LittleLearnerApp> createState() =>
      _LittleLearnerAppState();
}

class _LittleLearnerAppState extends State<LittleLearnerApp> {
  bool bengali = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Little Learner 3D',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
        ),
        scaffoldBackgroundColor:
            const Color(0xFFF5F3FF),
        fontFamily: 'Roboto',
      ),
      home: HomePage(
        bengali: bengali,
        onLanguageChanged: (value) {
          setState(() => bengali = value);
        },
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final bool bengali;
  final ValueChanged<bool> onLanguageChanged;

  const HomePage({
    super.key,
    required this.bengali,
    required this.onLanguageChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      AlphabetScreen(bengali: widget.bengali),
      NumbersScreen(bengali: widget.bengali),
      PandaGameScreen(bengali: widget.bengali),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFE7A3),
        title: const Text(
          '🌈 Little Learner 3D',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: ink,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(
                  value: false,
                  label: Text('EN'),
                ),
                ButtonSegment(
                  value: true,
                  label: Text('বাং'),
                ),
              ],
              selected: {widget.bengali},
              onSelectionChanged: (s) =>
                  widget.onLanguageChanged(s.first),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: tab,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) {
          setState(() => tab = v);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.abc_rounded),
            label: tr(widget.bengali, 'A to Z', 'অ আ ক খ'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.onetwothree_rounded),
            label: tr(widget.bengali, 'Numbers', 'সংখ্যা'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.extension_rounded),
            label: tr(widget.bengali, 'Game', 'খেলা'),
          ),
        ],
      ),
    );
  }
}

// ================= ALPHABET SCREEN =================

const alphabetWords = <String, String>{
  'A': 'Apple',
  'B': 'Ball',
  'C': 'Cat',
  'D': 'Dog',
  'E': 'Elephant',
  'F': 'Fish',
  'G': 'Grapes',
  'H': 'House',
  'I': 'Ice cream',
  'J': 'Juice',
  'K': 'Kite',
  'L': 'Lion',
  'M': 'Moon',
  'N': 'Nest',
  'O': 'Orange',
  'P': 'Parrot',
  'Q': 'Queen',
  'R': 'Rabbit',
  'S': 'Sun',
  'T': 'Tiger',
  'U': 'Umbrella',
  'V': 'Van',
  'W': 'Watch',
  'X': 'Xylophone',
  'Y': 'Yo-yo',
  'Z': 'Zebra',
};

const alphabetBn = <String, String>{
  'A': 'আপেল',
  'B': 'বল',
  'C': 'বিড়াল',
  'D': 'কুকুর',
  'E': 'হাতি',
  'F': 'মাছ',
  'G': 'আঙুর',
  'H': 'বাড়ি',
  'I': 'আইসক্রিম',
  'J': 'জুস',
  'K': 'ঘুড়ি',
  'L': 'সিংহ',
  'M': 'চাঁদ',
  'N': 'বাসা',
  'O': 'কমলালেবু',
  'P': 'টিয়া',
  'Q': 'রানি',
  'R': 'খরগোশ',
  'S': 'সূর্য',
  'T': 'বাঘ',
  'U': 'ছাতা',
  'V': 'গাড়ি',
  'W': 'ঘড়ি',
  'X': 'বাদ্যযন্ত্র',
  'Y': 'ইয়ো-ইয়ো',
  'Z': 'জেব্রা',
};

const alphabetEmoji = <String, String>{
  'A': '🍎',
  'B': '⚽',
  'C': '🐱',
  'D': '🐶',
  'E': '🐘',
  'F': '🐟',
  'G': '🍇',
  'H': '🏠',
  'I': '🍦',
  'J': '🧃',
  'K': '🪁',
  'L': '🦁',
  'M': '🌙',
  'N': '🪺',
  'O': '🍊',
  'P': '🦜',
  'Q': '👑',
  'R': '🐰',
  'S': '☀️',
  'T': '🐯',
  'U': '☂️',
  'V': '🚐',
  'W': '⌚',
  'X': '🎼',
  'Y': '🪀',
  'Z': '🦓',
};

class AlphabetScreen extends StatelessWidget {
  final bool bengali;

  const AlphabetScreen({
    super.key,
    required this.bengali,
  });

  @override
  Widget build(BuildContext context) {
    final letters = alphabetWords.keys.toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Text('🔤', style: TextStyle(fontSize: 38)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(bengali, "Let's learn A to Z!", 'চলো অক্ষর শিখি!'),
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: ink,
                      ),
                    ),
                    Text(
                      tr(bengali, 'Tap a card to learn a letter',
                          'অক্ষর শিখতে কার্ডে চাপ দাও'),
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            itemCount: letters.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.88,
            ),
            itemBuilder: (context, index) {
              final letter = letters[index];
              final color = [
                const Color(0xFFF28B89),
                const Color(0xFF69C6B7),
                const Color(0xFFFFB84D),
                const Color(0xFF798ACD),
                const Color(0xFF82C68D),
                const Color(0xFFB96AC6),
              ][index % 6];

              return InkWell(
                borderRadius: BorderRadius.circular(26),
                onTap: () {
                  final word = bengali
                      ? alphabetBn[letter]!
                      : alphabetWords[letter]!;
                  speakLearning(
                    bengali
                        ? '$letter, $word'
                        : '$letter for ${alphabetWords[letter]}',
                    bengali: bengali,
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: Colors.white,
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.28),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        letter,
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black26,
                              blurRadius: 5,
                              offset: Offset(2, 3),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        bengali
                            ? alphabetBn[letter]!
                            : alphabetWords[letter]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        alphabetEmoji[letter]!,
                        style: const TextStyle(fontSize: 22),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ================= NUMBERS SCREEN =================

class NumbersScreen extends StatelessWidget {
  final bool bengali;

  const NumbersScreen({
    super.key,
    required this.bengali,
  });

  static const banglaNumbers = [
    'শূন্য', 'এক', 'দুই', 'তিন', 'চার',
    'পাঁচ', 'ছয়', 'সাত', 'আট', 'নয়',
    'দশ', 'এগারো', 'বারো', 'তেরো', 'চৌদ্দ',
    'পনেরো', 'ষোলো', 'সতেরো', 'আঠারো', 'উনিশ',
    'বিশ',
  ];

  static const numberWords = [
    'Zero', 'One', 'Two', 'Three', 'Four',
    'Five', 'Six', 'Seven', 'Eight', 'Nine',
    'Ten', 'Eleven', 'Twelve', 'Thirteen',
    'Fourteen', 'Fifteen', 'Sixteen',
    'Seventeen', 'Eighteen', 'Nineteen', 'Twenty',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              const Text('🔢', style: TextStyle(fontSize: 38)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  tr(bengali, 'Learn Numbers 0 to 20',
                      'চলো সংখ্যা শিখি ০ থেকে ২০'),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: ink,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: 21,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, index) {
              final color = Colors.primaries[
                  index % Colors.primaries.length].shade300;

              return InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {
                  speakLearning(
                    bengali
                        ? banglaNumbers[index]
                        : numberWords[index],
                    bengali: bengali,
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        bengali
                            ? index.toString().replaceAllMapped(
                                RegExp(r'[0-9]'),
                                (m) => '০১২৩৪৫৬৭৮৯'[
                                    int.parse(m[0]!)],
                              )
                            : '$index',
                        style: const TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        bengali
                            ? banglaNumbers[index]
                            : numberWords[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ================= PANDA GAME =================

class GameQuestion {
  final String question;
  final String answer;
  final List<String> options;
  final String voiceText;

  const GameQuestion({
    required this.question,
    required this.answer,
    required this.options,
    required this.voiceText,
  });
}

class PandaGameScreen extends StatefulWidget {
  final bool bengali;

  const PandaGameScreen({
    super.key,
    required this.bengali,
  });

  @override
  State<PandaGameScreen> createState() =>
      _PandaGameScreenState();
}

class _PandaGameScreenState extends State<PandaGameScreen> {
  final Random random = Random();

  int mode = 0;
  int score = 0;
  int total = 0;
  int pandaMood = 0;

  String? selected;
  bool answered = false;

  late GameQuestion currentQuestion;

  static const fruits = [
    ['🍎', 'Apple', 'আপেল'],
    ['🍌', 'Banana', 'কলা'],
    ['🍇', 'Grapes', 'আঙুর'],
    ['🍊', 'Orange', 'কমলালেবু'],
    ['🥭', 'Mango', 'আম'],
    ['🍉', 'Watermelon', 'তরমুজ'],
    ['🍓', 'Strawberry', 'স্ট্রবেরি'],
    ['🍍', 'Pineapple', 'আনারস'],
  ];

  @override
  void initState() {
    super.initState();
    currentQuestion = createQuestion();
  }

  String getText(String en, String bn) =>
      tr(widget.bengali, en, bn);

  GameQuestion createQuestion() {
    if (mode == 0) {
      final correct = fruits[random.nextInt(fruits.length)];
      final others = fruits.where((f) => f != correct).toList()
        ..shuffle();

      final choices = [
        correct,
        ...others.take(3),
      ]..shuffle();

      return GameQuestion(
        question: getText(
          'Find ${correct[1]}!',
          '${correct[2]} খুঁজে বের করো!',
        ),
        answer: correct[0],
        options: choices.map((f) => f[0]).toList(),
        voiceText: correct[1],
      );
    }

    if (mode == 1) {
      final letters = alphabetWords.keys.toList();
      final correct = letters[random.nextInt(letters.length)];
      final options = [correct];

      while (options.length < 4) {
        final candidate = letters[random.nextInt(letters.length)];
        if (!options.contains(candidate)) {
          options.add(candidate);
        }
      }

      options.shuffle();

      return GameQuestion(
        question: getText(
          'Find letter $correct',
          '$correct অক্ষরটি খুঁজে বের করো',
        ),
        answer: correct,
        options: options,
        voiceText: correct,
      );
    }

    final correct = random.nextInt(20) + 1;
    final options = [correct];

    while (options.length < 4) {
      final candidate = random.nextInt(20) + 1;
      if (!options.contains(candidate)) {
        options.add(candidate);
      }
    }

    options.shuffle();

    return GameQuestion(
      question: getText(
        'Find number $correct',
        '$correct সংখ্যাটি খুঁজে বের করো',
      ),
      answer: '$correct',
      options: options.map((n) => '$n').toList(),
      voiceText: '$correct',
    );
  }

  void nextQuestion() {
    setState(() {
      selected = null;
      answered = false;
      currentQuestion = createQuestion();
    });
  }

  void checkAnswer(String value) {
    if (answered) return;

    final correct = value == currentQuestion.answer;

    setState(() {
      selected = value;
      answered = true;
      total++;
      pandaMood = correct ? 1 : -1;
      if (correct) score++;
    });

    speakLearning(
      correct
          ? getText('Wonderful! Correct answer!', 'দারুণ! সঠিক উত্তর!')
          : getText('Try again next time!', 'আবার চেষ্টা করো!'),
      bengali: widget.bengali,
    );
  }

  void changeMode(int newMode) {
    setState(() {
      mode = newMode;
      selected = null;
      answered = false;
      currentQuestion = createQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFB9A7FF),
                  Color(0xFF8EC5FC),
                ],
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              children: [
                Text(
                  getText(
                    'Play & Learn with Panda!',
                    'পান্ডার সঙ্গে খেলো ও শেখো!',
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                AnimatedScale(
                  scale: pandaMood == 1 ? 1.12 : 1,
                  duration: const Duration(milliseconds: 250),
                  child: const Text(
                    '🐼',
                    style: TextStyle(fontSize: 105),
                  ),
                ),
                Text(
                  pandaMood == 1
                      ? '🎉 ⭐ 🎉'
                      : pandaMood == -1
                          ? '💪 😊 💪'
                          : '👋 😊 👋',
                  style: const TextStyle(fontSize: 25),
                ),
                Text(
                  getText(
                    'Hello Little Learner!',
                    'হ্যালো ছোট্ট বন্ধু!',
                  ),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Expanded(
                child: _scoreCard(
                  '⭐',
                  getText('Score', 'স্কোর'),
                  '$score',
                  Colors.orange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _scoreCard(
                  '🎯',
                  getText('Played', 'খেলেছ'),
                  '$total',
                  Colors.purple,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            getText('Choose Your Game', 'তোমার খেলা বেছে নাও'),
            style: const TextStyle(
              color: ink,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              _modeButton(0, '🍎', 'Fruits', 'ফল'),
              const SizedBox(width: 8),
              _modeButton(1, '🔤', 'ABC', 'অক্ষর'),
              const SizedBox(width: 8),
              _modeButton(2, '🔢', '123', 'সংখ্যা'),
            ],
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: purple.withOpacity(0.10),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  getText('Panda asks...', 'পান্ডা জিজ্ঞাসা করছে...'),
                  style: const TextStyle(
                    color: purple,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  currentQuestion.question,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    color: ink,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 20),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: currentQuestion.options.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.5,
                  ),
                  itemBuilder: (context, index) {
                    final option = currentQuestion.options[index];
                    final isCorrect =
                        option == currentQuestion.answer;
                    final isSelected = option == selected;

                    Color color = const Color(0xFFF1EDFF);

                    if (answered && isSelected) {
                      color = isCorrect
                          ? Colors.green.shade100
                          : Colors.red.shade100;
                    }

                    if (answered && isCorrect) {
                      color = Colors.green.shade100;
                    }

                    return InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => checkAnswer(option),
                      child: Container(
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: answered && isCorrect
                                ? Colors.green
                                : purple.withOpacity(0.25),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            option,
                            style: TextStyle(
                              fontSize: mode == 0 ? 43 : 34,
                              fontWeight: FontWeight.w900,
                              color: ink,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                if (answered) ...[
                  const SizedBox(height: 16),
                  Text(
                    selected == currentQuestion.answer
                        ? getText('Excellent! 🎉', 'সাবাশ! 🎉')
                        : getText(
                            'Correct answer: ${currentQuestion.answer}',
                            'সঠিক উত্তর: ${currentQuestion.answer}',
                          ),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: selected == currentQuestion.answer
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                ],

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: answered ? nextQuestion : null,
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: Text(
                      getText('Next Question', 'পরের প্রশ্ন'),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor:
                          purple.withOpacity(0.35),
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          TextButton.icon(
            onPressed: () {
              setState(() {
                score = 0;
                total = 0;
                selected = null;
                answered = false;
                pandaMood = 0;
                currentQuestion = createQuestion();
              });
            },
            icon: const Icon(Icons.refresh),
            label: Text(
              getText('Reset Score', 'স্কোর আবার শুরু করো'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _scoreCard(
    String emoji,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    color: color,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _modeButton(
    int value,
    String emoji,
    String en,
    String bn,
  ) {
    final active = mode == value;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => changeMode(value),
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 13,
            horizontal: 5,
          ),
          decoration: BoxDecoration(
            color: active ? purple : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: active ? purple : Colors.black12,
            ),
          ),
          child: Column(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 25)),
              const SizedBox(height: 5),
              Text(
                getText(en, bn),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: active ? Colors.white : ink,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
