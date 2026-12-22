
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() => runApp(const LittleLearnerApp());

const purple = Color(0xFF6557D9);
const ink = Color(0xFF28234A);
final FlutterTts learnerTts = FlutterTts();

Future<void> speakLearning(String text, bool bn) async {
  try {
    await learnerTts.stop();
    await learnerTts.setLanguage(bn ? 'bn-IN' : 'en-US');
    await learnerTts.setSpeechRate(0.42);
    await learnerTts.setPitch(1.08);
    await learnerTts.speak(text);
  } catch (_) {}
}

String tr(bool bn, String en, String bnText) =>
    bn ? bnText : en;

String digit(int n) =>
    n.toString().replaceAllMapped(
      RegExp(r'[0-9]'),
      (m) => '০১২৩৪৫৬৭৮৯'[int.parse(m[0]!)],
    );

// ================= APP =================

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
        colorScheme: ColorScheme.fromSeed(seedColor: purple),
        scaffoldBackgroundColor: const Color(0xFFF5F3FF),
        fontFamily: 'Roboto',
      ),
      home: HomePage(
        bengali: bengali,
        onLanguageChanged: (v) =>
            setState(() => bengali = v),
      ),
    );
  }
}

// ================= HOME =================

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
        onDestinationSelected: (v) =>
            setState(() => tab = v),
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

// ================= ANIMATION ENGINE =================

class FloatingEmoji extends StatefulWidget {
  final String emoji;
  final double size;
  final Color? color;

  const FloatingEmoji({
    super.key,
    required this.emoji,
    this.size = 35,
    this.color,
  });

  @override
  State<FloatingEmoji> createState() => _FloatingEmojiState();
}

class _FloatingEmojiState extends State<FloatingEmoji>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<double> movement;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..repeat(reverse: true);

    movement = Tween<double>(
      begin: -7,
      end: 7,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: movement,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, movement.value),
          child: Transform.rotate(
            angle: movement.value / 70,
            child: child,
          ),
        );
      },
      child: Text(
        widget.emoji,
        style: TextStyle(fontSize: widget.size),
      ),
    );
  }
}

class AnimatedPanda extends StatefulWidget {
  final double size;
  final bool celebrate;

  const AnimatedPanda({
    super.key,
    this.size = 110,
    this.celebrate = false,
  });

  @override
  State<AnimatedPanda> createState() => _AnimatedPandaState();
}

class _AnimatedPandaState extends State<AnimatedPanda>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final jump = sin(controller.value * pi) * 16;

        return Transform.translate(
          offset: Offset(0, -jump),
          child: Transform.rotate(
            angle: sin(controller.value * pi * 2) * 0.06,
            child: child,
          ),
        );
      },
      child: Text(
        widget.celebrate ? '🐼🎉' : '🐼',
        style: TextStyle(fontSize: widget.size),
      ),
    );
  }
}

class AnimatedLearningCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String emoji;
  final Color color;
  final VoidCallback onTap;

  const AnimatedLearningCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.color,
    required this.onTap,
  });

  @override
  State<AnimatedLearningCard> createState() =>
      _AnimatedLearningCardState();
}

class _AnimatedLearningCardState
    extends State<AnimatedLearningCard> {
  bool pressed = false;

  void handleTap() {
    setState(() => pressed = true);
    widget.onTap();

    Future.delayed(const Duration(milliseconds: 220), () {
      if (mounted) setState(() => pressed = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(25),
      onTap: handleTap,
      child: AnimatedScale(
        scale: pressed ? 0.90 : 1,
        duration: const Duration(milliseconds: 180),
        child: Container(
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.25),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 43,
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
              const SizedBox(height: 7),
              Text(
                widget.subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 5),
              FloatingEmoji(
                emoji: widget.emoji,
                size: 29,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= ALPHABET =================

const alphabetWords = <String, String>{
  'A':'Apple','B':'Ball','C':'Cat','D':'Dog',
  'E':'Elephant','F':'Fish','G':'Grapes',
  'H':'House','I':'Ice cream','J':'Juice',
  'K':'Kite','L':'Lion','M':'Moon','N':'Nest',
  'O':'Orange','P':'Parrot','Q':'Queen',
  'R':'Rabbit','S':'Sun','T':'Tiger',
  'U':'Umbrella','V':'Van','W':'Watch',
  'X':'Xylophone','Y':'Yo-yo','Z':'Zebra',
};

const alphabetBn = <String, String>{
  'A':'আপেল','B':'বল','C':'বিড়াল','D':'কুকুর',
  'E':'হাতি','F':'মাছ','G':'আঙুর','H':'বাড়ি',
  'I':'আইসক্রিম','J':'জুস','K':'ঘুড়ি','L':'সিংহ',
  'M':'চাঁদ','N':'বাসা','O':'কমলালেবু','P':'টিয়া',
  'Q':'রানি','R':'খরগোশ','S':'সূর্য','T':'বাঘ',
  'U':'ছাতা','V':'গাড়ি','W':'ঘড়ি','X':'বাদ্যযন্ত্র',
  'Y':'ইয়ো-ইয়ো','Z':'জেব্রা',
};

const alphabetEmoji = <String, String>{
  'A':'🍎','B':'⚽','C':'🐱','D':'🐶',
  'E':'🐘','F':'🐟','G':'🍇','H':'🏠',
  'I':'🍦','J':'🧃','K':'🪁','L':'🦁',
  'M':'🌙','N':'🪺','O':'🍊','P':'🦜',
  'Q':'👑','R':'🐰','S':'☀️','T':'🐯',
  'U':'☂️','V':'🚐','W':'⌚','X':'🎼',
  'Y':'🪀','Z':'🦓',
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
              const FloatingEmoji(emoji: '🔤', size: 42),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(bengali, "Let's learn A to Z!",
                          'চলো অক্ষর শিখি!'),
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: ink,
                      ),
                    ),
                    Text(
                      tr(bengali, 'Tap a card to learn',
                          'শিখতে কার্ডে চাপ দাও'),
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
              final colors = [
                const Color(0xFFF28B89),
                const Color(0xFF69C6B7),
                const Color(0xFFFFB84D),
                const Color(0xFF798ACD),
                const Color(0xFF82C68D),
                const Color(0xFFB96AC6),
              ];

              return AnimatedLearningCard(
                title: letter,
                subtitle: bengali
                    ? alphabetBn[letter]!
                    : alphabetWords[letter]!,
                emoji: alphabetEmoji[letter]!,
                color: colors[index % colors.length],
                onTap: () {
                  final word = bengali
                      ? alphabetBn[letter]!
                      : alphabetWords[letter]!;

                  speakLearning(
                    '$letter, $word',
                    bengali,
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

// ================= NUMBERS =================

class NumbersScreen extends StatelessWidget {
  final bool bengali;

  const NumbersScreen({
    super.key,
    required this.bengali,
  });

  static const bnNumbers = [
    'শূন্য','এক','দুই','তিন','চার','পাঁচ','ছয়',
    'সাত','আট','নয়','দশ','এগারো','বারো',
    'তেরো','চৌদ্দ','পনেরো','ষোলো','সতেরো',
    'আঠারো','উনিশ','বিশ',
  ];

  static const enNumbers = [
    'Zero','One','Two','Three','Four','Five',
    'Six','Seven','Eight','Nine','Ten','Eleven',
    'Twelve','Thirteen','Fourteen','Fifteen',
    'Sixteen','Seventeen','Eighteen','Nineteen','Twenty',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              const FloatingEmoji(emoji: '🔢', size: 42),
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
              final colors = Colors.primaries;
              return AnimatedLearningCard(
                title: bengali ? digit(index) : '$index',
                subtitle: bengali
                    ? bnNumbers[index]
                    : enNumbers[index],
                emoji: '⭐',
                color: colors[index % colors.length].shade300,
                onTap: () => speakLearning(
                  bengali ? bnNumbers[index] : enNumbers[index],
                  bengali,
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

  String? selected;
  bool answered = false;

  late String question;
  late String answer;
  late String voiceText;
  late List<String> options;

  String t(String en, String bn) =>
      tr(widget.bengali, en, bn);

  static const fruits = [
    ['🍎','Apple','আপেল'],
    ['🍌','Banana','কলা'],
    ['🍇','Grapes','আঙুর'],
    ['🍊','Orange','কমলালেবু'],
    ['🥭','Mango','আম'],
    ['🍉','Watermelon','তরমুজ'],
    ['🍓','Strawberry','স্ট্রবেরি'],
    ['🍍','Pineapple','আনারস'],
  ];

  @override
  void initState() {
    super.initState();
    makeQuestion();
  }

  void makeQuestion() {
    if (mode == 0) {
      final correct = fruits[random.nextInt(fruits.length)];
      final others = fruits.where((f) => f != correct).toList()
        ..shuffle();

      final choices = [correct, ...others.take(3)]..shuffle();

      question = t(
        'Find ${correct[1]}!',
        '${correct[2]} খুঁজে বের করো!',
      );
      answer = correct[0];
      voiceText = correct[1];
      options = choices.map((f) => f[0]).toList();
    } else if (mode == 1) {
      final letters = alphabetWords.keys.toList();
      final correct = letters[random.nextInt(letters.length)];
      final choices = <String>[correct];

      while (choices.length < 4) {
        final item = letters[random.nextInt(letters.length)];
        if (!choices.contains(item)) choices.add(item);
      }

      choices.shuffle();
      question = t('Find letter $correct', '$correct খুঁজে বের করো');
      answer = correct;
      voiceText = correct;
      options = choices;
    } else {
      final correct = random.nextInt(20) + 1;
      final choices = <int>[correct];

      while (choices.length < 4) {
        final item = random.nextInt(20) + 1;
        if (!choices.contains(item)) choices.add(item);
      }

      choices.shuffle();
      question = t('Find number $correct',
          '${digit(correct)} খুঁজে বের করো');
      answer = '$correct';
      voiceText = '$correct';
      options = choices.map((n) => '$n').toList();
    }
  }

  void changeMode(int value) {
    setState(() {
      mode = value;
      selected = null;
      answered = false;
      makeQuestion();
    });
  }

  void checkAnswer(String value) {
    if (answered) return;

    final correct = value == answer;

    setState(() {
      selected = value;
      answered = true;
      total++;
      if (correct) score++;
    });

    speakLearning(
      correct
          ? t('Wonderful! Great job!', 'দারুণ! খুব ভালো!')
          : t('Try again next time!', 'আবার চেষ্টা করো!'),
      widget.bengali,
    );
  }

  void nextQuestion() {
    setState(() {
      selected = null;
      answered = false;
      makeQuestion();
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
                  t('Play & Learn with Panda!',
                      'পান্ডার সঙ্গে খেলো ও শেখো!'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                const AnimatedPanda(size: 115),
                Text(
                  t('Hello Little Learner!',
                      'হ্যালো ছোট্ট বন্ধু!'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              _score('⭐', t('Score', 'স্কোর'), '$score'),
              const SizedBox(width: 12),
              _score('🎯', t('Played', 'খেলেছ'), '$total'),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            t('Choose Your Game', 'খেলা বেছে নাও'),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: ink,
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
            ),
            child: Column(
              children: [
                const FloatingEmoji(emoji: '🐼', size: 48),
                const SizedBox(height: 8),
                Text(
                  t('Panda asks...', 'পান্ডা জিজ্ঞাসা করছে...'),
                  style: const TextStyle(
                    color: purple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  question,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: ink,
                  ),
                ),
                const SizedBox(height: 20),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: options.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.5,
                  ),
                  itemBuilder: (context, index) {
                    final option = options[index];
                    final isCorrect = option == answer;

                    Color color = const Color(0xFFF1EDFF);

                    if (answered && isCorrect) {
                      color = Colors.green.shade100;
                    } else if (answered && option == selected) {
                      color = Colors.red.shade100;
                    }

                    return InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => checkAnswer(option),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: answered && isCorrect
                                ? Colors.green
                                : purple.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            option,
                            style: TextStyle(
                              fontSize: mode == 0 ? 42 : 32,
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
                  const SizedBox(height: 15),
                  Text(
                    selected == answer
                        ? t('Excellent! 🎉', 'সাবাশ! 🎉')
                        : t('Correct answer: $answer',
                            'সঠিক উত্তর: $answer'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: selected == answer
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                  if (selected == answer)
                    const FloatingEmoji(
                      emoji: '🌟🎊🏆',
                      size: 32,
                    ),
                ],

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: answered ? nextQuestion : null,
                    icon: const Icon(Icons.arrow_forward),
                    label: Text(
                      t('Next Question', 'পরের প্রশ্ন'),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(15),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          TextButton.icon(
            onPressed: () {
              setState(() {
                score = 0;
                total = 0;
                selected = null;
                answered = false;
                makeQuestion();
              });
            },
            icon: const Icon(Icons.refresh),
            label: Text(t('Reset Score', 'স্কোর রিসেট')),
          ),
        ],
      ),
    );
  }

  Widget _score(String emoji, String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 25)),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(color: Colors.grey)),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 22,
                      color: purple,
                      fontWeight: FontWeight.w900,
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
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: active ? purple : Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              FloatingEmoji(emoji: emoji, size: 26),
              const SizedBox(height: 5),
              Text(
                t(en, bn),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: active ? Colors.white : ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
