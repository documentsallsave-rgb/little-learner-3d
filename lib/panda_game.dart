
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

enum PandaMode { alphabet, numbers, spelling }

class PandaQuestion {
  final String question;
  final String answer;
  final List<String> options;
  final String emoji;

  const PandaQuestion({
    required this.question,
    required this.answer,
    required this.options,
    required this.emoji,
  });
}

class PandaAdventureScreen extends StatefulWidget {
  final bool bengali;

  const PandaAdventureScreen({
    super.key,
    this.bengali = false,
  });

  @override
  State<PandaAdventureScreen> createState() =>
      _PandaAdventureScreenState();
}

class _PandaAdventureScreenState
    extends State<PandaAdventureScreen>
    with SingleTickerProviderStateMixin {

  final FlutterTts tts = FlutterTts();
  final Random random = Random();

  late AnimationController pandaController;

  PandaMode mode = PandaMode.alphabet;

  int score = 0;
  int level = 1;
  int questionNumber = 0;

  bool answered = false;
  bool correct = false;

  String selectedAnswer = '';

  late PandaQuestion question;

  final List<Map<String, String>> alphabet = [
    {'letter':'A','word':'Apple','emoji':'🍎'},
    {'letter':'B','word':'Ball','emoji':'⚽'},
    {'letter':'C','word':'Cat','emoji':'🐱'},
    {'letter':'D','word':'Dog','emoji':'🐶'},
    {'letter':'E','word':'Elephant','emoji':'🐘'},
    {'letter':'F','word':'Fish','emoji':'🐟'},
    {'letter':'G','word':'Grapes','emoji':'🍇'},
    {'letter':'H','word':'House','emoji':'🏠'},
    {'letter':'I','word':'Ice Cream','emoji':'🍦'},
    {'letter':'J','word':'Juice','emoji':'🧃'},
    {'letter':'K','word':'Kite','emoji':'🪁'},
    {'letter':'L','word':'Lion','emoji':'🦁'},
    {'letter':'M','word':'Mango','emoji':'🥭'},
    {'letter':'N','word':'Nest','emoji':'🪺'},
    {'letter':'O','word':'Orange','emoji':'🍊'},
    {'letter':'P','word':'Parrot','emoji':'🦜'},
    {'letter':'Q','word':'Queen','emoji':'👑'},
    {'letter':'R','word':'Rabbit','emoji':'🐰'},
    {'letter':'S','word':'Sun','emoji':'☀️'},
    {'letter':'T','word':'Tiger','emoji':'🐯'},
    {'letter':'U','word':'Umbrella','emoji':'☂️'},
    {'letter':'V','word':'Van','emoji':'🚐'},
    {'letter':'W','word':'Watch','emoji':'⌚'},
    {'letter':'X','word':'Xylophone','emoji':'🎵'},
    {'letter':'Y','word':'Yo-Yo','emoji':'🪀'},
    {'letter':'Z','word':'Zebra','emoji':'🦓'},
  ];

  final List<String> numberWords = [
    'ONE','TWO','THREE','FOUR','FIVE',
    'SIX','SEVEN','EIGHT','NINE','TEN'
  ];

  @override
  void initState() {
    super.initState();

    pandaController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
      lowerBound: 0.0,
      upperBound: 0.08,
    )..repeat(reverse: true);

    question = createQuestion();
    setupVoice();
  }

  Future<void> setupVoice() async {
    try {
      await tts.setLanguage(
        widget.bengali ? 'bn-IN' : 'en-US',
      );
      await tts.setSpeechRate(0.42);
      await tts.setPitch(1.15);
    } catch (_) {}
  }

  Future<void> speak(String text) async {
    try {
      await setupVoice();
      await tts.stop();
      await tts.speak(text);
    } catch (_) {}
  }

  String get pandaGreeting => widget.bengali
      ? 'হ্যালো বন্ধু! আমি মিলো পান্ডা। চলো খেলতে খেলতে শিখি!'
      : 'Hello friend! I am Milo Panda. Let us learn and play!';

  String get title => widget.bengali
      ? 'মিলোর সঙ্গে শেখো'
      : 'Learn with Milo';

  PandaQuestion createQuestion() {
    if (mode == PandaMode.alphabet) {
      final item = alphabet[random.nextInt(alphabet.length)];

      final others = alphabet
          .where((x) => x['word'] != item['word'])
          .map((x) => x['word']!)
          .toList()
        ..shuffle(random);

      final options = [
        item['word']!,
        others[0],
        others[1],
      ]..shuffle(random);

      return PandaQuestion(
        question: widget.bengali
            ? '${item['letter']} দিয়ে কোন শব্দটি শুরু?'
            : 'Which word starts with ${item['letter']}?',
        answer: item['word']!,
        options: options,
        emoji: item['emoji']!,
      );
    }

    if (mode == PandaMode.numbers) {
      final count = random.nextInt(10) + 1;

      final options = <String>{count.toString()};

      while (options.length < 3) {
        options.add((random.nextInt(10) + 1).toString());
      }

      final list = options.toList()..shuffle(random);

      return PandaQuestion(
        question: widget.bengali
            ? 'কতগুলো বস্তু আছে গুনে বলো!'
            : 'Count the objects!',
        answer: count.toString(),
        options: list,
        emoji: List.filled(count, '🍎').join(),
      );
    }

    const words = [
      'APPLE','BALL','CAT','DOG','FISH',
      'MANGO','TIGER','ZEBRA','LION','HOUSE'
    ];

    final word = words[random.nextInt(words.length)];

    final wrongWords = words
        .where((x) => x != word)
        .toList()
      ..shuffle(random);

    final options = [
      word,
      wrongWords[0],
      wrongWords[1],
    ]..shuffle(random);

    return PandaQuestion(
      question: widget.bengali
          ? 'সঠিক বানানটি নির্বাচন করো!'
          : 'Choose the correct spelling!',
      answer: word,
      options: options,
      emoji: '🧩',
    );
  }

  void selectAnswer(String value) {
    if (answered) return;

    final isCorrect = value == question.answer;

    setState(() {
      selectedAnswer = value;
      answered = true;
      correct = isCorrect;

      if (isCorrect) {
        score += 10;
      }
    });

    if (isCorrect) {
      speak(widget.bengali
          ? 'খুব ভালো! তুমি পেরেছ!'
          : 'Amazing! You did it!');
    } else {
      speak(widget.bengali
          ? 'আবার চেষ্টা করো বন্ধু!'
          : 'Try again, my friend!');
    }
  }

  void nextQuestion() {
    setState(() {
      questionNumber++;

      if (questionNumber % 5 == 0) {
        level++;
      }

      answered = false;
      correct = false;
      selectedAnswer = '';

      question = createQuestion();
    });

    speak(question.question);
  }

  void changeMode(PandaMode newMode) {
    setState(() {
      mode = newMode;
      questionNumber = 0;
      answered = false;
      correct = false;
      selectedAnswer = '';
      question = createQuestion();
    });

    speak(question.question);
  }

  @override
  void dispose() {
    pandaController.dispose();
    tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFFFF3D6),
            Color(0xFFE6F4FF),
            Color(0xFFFCE4EC),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    buildHeader(),
                    const SizedBox(height: 14),
                    buildPanda(),
                    const SizedBox(height: 12),
                    buildStats(),
                    const SizedBox(height: 20),
                    buildGameModes(),
                    const SizedBox(height: 20),
                    buildQuestionCard(),
                    const SizedBox(height: 15),
                    buildOptions(),
                    const SizedBox(height: 15),
                    if (answered) buildResult(),
                    const SizedBox(height: 15),
                    const Text(
                      '⭐ Learn • Play • Smile ⭐',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF554477),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Row(
      children: [
        const Text('🌈', style: TextStyle(fontSize: 30)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Color(0xFF34245D),
            ),
          ),
        ),
        IconButton(
          onPressed: () => speak(pandaGreeting),
          icon: const Icon(Icons.volume_up_rounded),
        ),
      ],
    );
  }

  Widget buildPanda() {
    return AnimatedBuilder(
      animation: pandaController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            0,
            -pandaController.value * 45,
          ),
          child: child,
        );
      },
      child: GestureDetector(
        onTap: () => speak(pandaGreeting),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            gradient: const LinearGradient(
              colors: [
                Color(0xFFB8E8F8),
                Color(0xFFFFE0A8),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [
              const Text(
                '🐼',
                style: TextStyle(fontSize: 85),
              ),
              Text(
                widget.bengali
                    ? 'হাই! আমি মিলো!'
                    : 'Hi! I am Milo!',
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF34245D),
                ),
              ),
              Text(
                widget.bengali
                    ? 'চলো মজা করে শিখি!'
                    : 'Let us have fun learning!',
                style: const TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStats() {
    return Row(
      children: [
        Expanded(
          child: statCard(
            '⭐ $score',
            widget.bengali ? 'পয়েন্ট' : 'Points',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: statCard(
            '🏆 $level',
            widget.bengali ? 'লেভেল' : 'Level',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: statCard(
            '🎮 ${questionNumber + 1}',
            widget.bengali ? 'প্রশ্ন' : 'Question',
          ),
        ),
      ],
    );
  }

  Widget statCard(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget buildGameModes() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        modeButton(
          '🔤 ABC',
          PandaMode.alphabet,
        ),
        modeButton(
          '🔢 123',
          PandaMode.numbers,
        ),
        modeButton(
          '🧩 Spelling',
          PandaMode.spelling,
        ),
      ],
    );
  }

  Widget modeButton(String label, PandaMode value) {
    final active = mode == value;

    return ElevatedButton(
      onPressed: () => changeMode(value),
      style: ElevatedButton.styleFrom(
        backgroundColor: active
            ? const Color(0xFF7257D9)
            : Colors.white,
        foregroundColor: active
            ? Colors.white
            : const Color(0xFF34245D),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget buildQuestionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFBCA7F5),
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Text(
            question.emoji,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 38),
          ),
          const SizedBox(height: 12),
          Text(
            question.question,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF34245D),
            ),
          ),
          IconButton(
            onPressed: () => speak(question.question),
            icon: const Icon(
              Icons.volume_up,
              color: Color(0xFF7257D9),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildOptions() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 2.0,
      children: question.options.map((option) {
        final isSelected = selectedAnswer == option;

        Color color = Colors.white;

        if (answered && option == question.answer) {
          color = const Color(0xFFB9F6CA);
        } else if (answered && isSelected) {
          color = const Color(0xFFFFCDD2);
        }

        return ElevatedButton(
          onPressed: answered
              ? null
              : () => selectAnswer(option),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: const Color(0xFF34245D),
            disabledBackgroundColor: color,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Text(
            option,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 19,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget buildResult() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: correct
            ? const Color(0xFFC8F7D4)
            : const Color(0xFFFFE0B2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            correct ? '🎉 🐼 ⭐' : '🐼 💛',
            style: const TextStyle(fontSize: 35),
          ),
          Text(
            correct
                ? (widget.bengali
                    ? 'দারুণ করেছ বন্ধু!'
                    : 'Well done, friend!')
                : (widget.bengali
                    ? 'সঠিক উত্তর: ${question.answer}'
                    : 'Correct answer: ${question.answer}'),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Color(0xFF34245D),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: nextQuestion,
            icon: const Icon(Icons.arrow_forward),
            label: Text(
              widget.bengali
                  ? 'পরের প্রশ্ন'
                  : 'Next Adventure',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF7257D9),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
