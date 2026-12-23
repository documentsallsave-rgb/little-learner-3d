
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LittleLearnerApp());
}

// COLORS
const Color bg = Color(0xFF08051F);
const Color purple = Color(0xFF874BFF);
const Color pink = Color(0xFFFF3FCB);
const Color blue = Color(0xFF268BFF);
const Color cardColor = Color(0xFF19134B);

final FlutterTts tts = FlutterTts();

Future<void> say(String text, bool bn) async {
  try {
    await tts.stop();
    await tts.setLanguage(bn ? 'bn-IN' : 'en-US');
    await tts.setSpeechRate(0.42);
    await tts.setPitch(1.08);
    await tts.speak(text);
  } catch (e) {
    debugPrint('TTS Error: $e');
  }
}

// APP
class LittleLearnerApp extends StatefulWidget {
  const LittleLearnerApp({super.key});

  @override
  State<LittleLearnerApp> createState() =>
      _LittleLearnerAppState();
}

class _LittleLearnerAppState extends State<LittleLearnerApp> {
  bool bn = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Little Learner 3D',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: MainScreen(
        bn: bn,
        onLanguage: (value) => setState(() => bn = value),
      ),
    );
  }
}

// MAIN NAVIGATION
class MainScreen extends StatefulWidget {
  final bool bn;
  final ValueChanged<bool> onLanguage;

  const MainScreen({
    super.key,
    required this.bn,
    required this.onLanguage,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        bn: widget.bn,
        onLanguage: widget.onLanguage,
        go: (v) => setState(() => tab = v),
      ),
      AlphabetPage(bn: widget.bn),
      NumbersPage(bn: widget.bn),
      PandaGamePage(bn: widget.bn),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: tab,
          children: pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF100A32),
        indicatorColor: pink.withOpacity(0.25),
        selectedIndex: tab,
        onDestinationSelected: (v) {
          setState(() => tab = v);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_rounded),
            label: widget.bn ? 'হোম' : 'Home',
          ),
          NavigationDestination(
            icon: const Icon(Icons.abc_rounded),
            label: widget.bn ? 'বর্ণমালা' : 'A to Z',
          ),
          NavigationDestination(
            icon: const Icon(Icons.numbers_rounded),
            label: widget.bn ? 'সংখ্যা' : 'Numbers',
          ),
          NavigationDestination(
            icon: const Icon(Icons.sports_esports_rounded),
            label: widget.bn ? 'গেম' : 'Games',
          ),
        ],
      ),
    );
  }
}

// HOME PAGE
class HomePage extends StatelessWidget {
  final bool bn;
  final ValueChanged<bool> onLanguage;
  final ValueChanged<int> go;

  const HomePage({
    super.key,
    required this.bn,
    required this.onLanguage,
    required this.go,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            const Text('🐼', style: TextStyle(fontSize: 38)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                bn ? 'হ্যালো, ছোট্ট শিক্ষার্থী!' : 'Hello, Little Learner!',
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            LangSwitch(bn: bn, changed: onLanguage),
          ],
        ),
        const SizedBox(height: 18),
        NeonCard(
          child: Column(
            children: [
              const Text('🐼', style: TextStyle(fontSize: 110)),
              const Text(
                'Little Learner 3D',
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.w900,
                  shadows: [
                    Shadow(color: pink, blurRadius: 18),
                  ],
                ),
              ),
              Text(
                bn
                    ? 'শিখুন • খেলুন • এগিয়ে যান'
                    : 'LEARN • PLAY • GROW',
                style: const TextStyle(
                  color: Color(0xFFFFA9E9),
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              const Row(
                children: [
                  Expanded(
                    child: Stat(
                      icon: '⭐',
                      label: 'Level 1',
                      value: '120 XP',
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Stat(
                      icon: '🏆',
                      label: 'Points',
                      value: '120',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          bn ? 'আজ কী শিখবে?' : 'WHAT WILL YOU LEARN TODAY?',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: HomeTile(
                title: 'A to Z',
                subtitle: bn ? 'বর্ণ ও শব্দ' : 'Letters & spelling',
                icon: '🔤',
                color: purple,
                onTap: () => go(1),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: HomeTile(
                title: bn ? 'সংখ্যা' : 'Numbers',
                subtitle: bn ? 'গণনা শিখুন' : 'Count & spell',
                icon: '🔢',
                color: blue,
                onTap: () => go(2),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: HomeTile(
                title: bn ? 'গেম' : 'Games',
                subtitle: bn ? 'খেলুন ও শিখুন' : 'Play & learn',
                icon: '🎮',
                color: pink,
                onTap: () => go(3),
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        NeonCard(
          child: Text(
            bn
                ? 'প্রতিদিন একটু একটু করে শেখো। তুমি পারবে! 🌟'
                : 'A little learning every day. You can do it! 🌟',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

// LANGUAGE SWITCH
class LangSwitch extends StatelessWidget {
  final bool bn;
  final ValueChanged<bool> changed;

  const LangSwitch({
    super.key,
    required this.bn,
    required this.changed,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<bool>(
      onSelected: changed,
      color: cardColor,
      itemBuilder: (context) => const [
        PopupMenuItem(value: false, child: Text('English')),
        PopupMenuItem(value: true, child: Text('বাংলা')),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: purple),
        ),
        child: Row(
          children: [
            const Icon(Icons.language, color: pink),
            const SizedBox(width: 6),
            Text(bn ? 'বাংলা' : 'EN'),
          ],
        ),
      ),
    );
  }
}

// ALPHABET DATA
const List<String> letters = [
  'A','B','C','D','E','F','G','H','I','J','K','L','M',
  'N','O','P','Q','R','S','T','U','V','W','X','Y','Z'
];

const List<String> words = [
  'Apple','Ball','Cat','Dog','Elephant','Fish','Grapes',
  'House','Ice Cream','Juice','Kite','Lion','Mango',
  'Nest','Orange','Parrot','Queen','Rabbit','Sun',
  'Tiger','Umbrella','Van','Watch','Xylophone','Yak','Zebra'
];

const List<String> emojis = [
  '🍎','⚽','🐱','🐶','🐘','🐟','🍇','🏠','🍦','🧃',
  '🪁','🦁','🥭','🪺','🍊','🦜','👑','🐰','☀️',
  '🐯','☂️','🚐','⌚','🎵','🐃','🦓'
];

// ALPHABET PAGE
class AlphabetPage extends StatefulWidget {
  final bool bn;

  const AlphabetPage({super.key, required this.bn});

  @override
  State<AlphabetPage> createState() => _AlphabetPageState();
}

class _AlphabetPageState extends State<AlphabetPage> {
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          widget.bn ? 'বর্ণমালা শিখি' : 'A to Z',
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          widget.bn
              ? 'অক্ষর, শব্দ ও বানান শিখুন'
              : 'Learn letters, words and spelling',
          style: const TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 22),
        NeonCard(
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    letters[selected],
                    style: const TextStyle(
                      fontSize: 85,
                      color: pink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          emojis[selected],
                          style: const TextStyle(fontSize: 65),
                        ),
                        Text(
                          words[selected].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 23,
                            color: Colors.amber,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          letters[selected].split('').join(' - '),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed: () => say(
                  '${letters[selected]} for ${words[selected]}',
                  false,
                ),
                icon: const Icon(Icons.volume_up),
                label: Text(widget.bn ? 'উচ্চারণ শুনুন' : 'Listen'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: pink,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 26,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final active = selected == index;
            return InkWell(
              onTap: () => setState(() => selected = index),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                decoration: BoxDecoration(
                  gradient: active
                      ? const LinearGradient(
                          colors: [pink, purple],
                        )
                      : null,
                  color: active ? null : cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: purple),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      emojis[index],
                      style: const TextStyle(fontSize: 30),
                    ),
                    Text(
                      letters[index],
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      words[index],
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 10),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// NUMBER DATA
const List<String> numberWords = [
  'ZERO','ONE','TWO','THREE','FOUR','FIVE','SIX',
  'SEVEN','EIGHT','NINE','TEN','ELEVEN','TWELVE',
  'THIRTEEN','FOURTEEN','FIFTEEN','SIXTEEN',
  'SEVENTEEN','EIGHTEEN','NINETEEN','TWENTY'
];

// NUMBERS PAGE
class NumbersPage extends StatefulWidget {
  final bool bn;

  const NumbersPage({super.key, required this.bn});

  @override
  State<NumbersPage> createState() => _NumbersPageState();
}

class _NumbersPageState extends State<NumbersPage> {
  int selected = 5;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        NeonCard(
          child: Row(
            children: [
              Text(
                '$selected',
                style: const TextStyle(
                  fontSize: 75,
                  color: blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      numberWords[selected],
                      style: const TextStyle(
                        fontSize: 26,
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(numberWords[selected].split('').join(' - ')),
                    Text(
                      widget.bn ? 'সংখ্যা $selected' : 'Number $selected',
                      style: const TextStyle(color: pink),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        ElevatedButton.icon(
          onPressed: () => say(numberWords[selected], false),
          icon: const Icon(Icons.volume_up),
          label: Text(
            widget.bn ? 'উচ্চারণ শুনুন' : 'Hear pronunciation',
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: blue,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(52),
          ),
        ),
        const SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 21,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 9,
            mainAxisSpacing: 9,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final active = selected == index;
            return InkWell(
              onTap: () {
                setState(() => selected = index);
                say(numberWords[index], false);
              },
              borderRadius: BorderRadius.circular(18),
              child: Container(
                decoration: BoxDecoration(
                  color: active ? blue : cardColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: purple),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$index',
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      numberWords[index],
                      style: const TextStyle(fontSize: 9),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// GAMES HOME
class PandaGamePage extends StatelessWidget {
  final bool bn;

  const PandaGamePage({super.key, required this.bn});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          bn ? 'পান্ডা গেমস' : 'Panda Games',
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          bn ? 'খেলুন, শিখুন ও স্টার জিতুন' : 'Play, learn and earn stars',
          style: const TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 20),
        NeonCard(
          child: Column(
            children: [
              const Text('🐼', style: TextStyle(fontSize: 110)),
              Text(
                bn ? 'সংখ্যার কুইজ!' : "Panda's Number Quiz!",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text('Choose the number: 5'),
              const SizedBox(height: 10),
              const Text(
                '⭐ 10 XP',
                style: TextStyle(
                  color: Colors.amber,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              const NumberQuiz(),
            ],
          ),
        ),
        const SizedBox(height: 18),
        GameTile(
          icon: '🔤',
          title: bn ? 'বানানের খেলা' : 'Spelling Fun',
          subtitle: bn ? 'শব্দের বানান করুন' : 'Spell the word',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SpellingGame(bn: bn),
            ),
          ),
        ),
        const SizedBox(height: 15),
        GameTile(
          icon: '🧩',
          title: bn ? 'মিল খুঁজুন' : 'Matching Game',
          subtitle: bn
              ? 'ছবির সঙ্গে শব্দ মেলান'
              : 'Match pictures and words',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MatchingGame(bn: bn),
            ),
          ),
        ),
      ],
    );
  }
}

// NUMBER QUIZ
class NumberQuiz extends StatefulWidget {
  const NumberQuiz({super.key});

  @override
  State<NumberQuiz> createState() => _NumberQuizState();
}

class _NumberQuizState extends State<NumberQuiz> {
  int question = 5;
  int xp = 0;
  String message = '';

  void check(int value) {
    setState(() {
      if (value == question) {
        xp += 10;
        message = '🎉 Correct! +10 XP';
      } else {
        message = '😊 Try again!';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: [5, 7, 0, 2].map((number) {
            return SizedBox(
              width: 125,
              height: 70,
              child: ElevatedButton(
                onPressed: () => check(number),
                style: ElevatedButton.styleFrom(
                  backgroundColor: number % 2 == 0 ? blue : pink,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
                child: Text(
                  '$number',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        Text(
          message,
          style: const TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text('Total XP: $xp'),
      ],
    );
  }
}

// SPELLING GAME
class SpellingGame extends StatefulWidget {
  final bool bn;

  const SpellingGame({super.key, required this.bn});

  @override
  State<SpellingGame> createState() => _SpellingGameState();
}

class _SpellingGameState extends State<SpellingGame> {
  final String answer = 'BALL';
  final List<String> letters = ['F', 'A', 'L', 'B', 'D', 'C', 'E'];
  final List<String> chosen = [];

  String message = '';

  void addLetter(String letter) {
    if (chosen.length >= answer.length) return;

    setState(() {
      chosen.add(letter);
      if (chosen.length == answer.length) {
        if (chosen.join() == answer) {
          message = '🎉 Excellent! Correct spelling!';
        } else {
          message = 'Try again! Tap Reset.';
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.bn ? 'বানানের খেলা' : 'Spelling Fun')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            widget.bn ? 'শব্দের বানান করুন' : 'Spell the word',
            style: const TextStyle(
              fontSize: 29,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            widget.bn
                ? 'সঠিক ক্রমে অক্ষরগুলো বেছে নিন'
                : 'Tap the letters in the correct order',
          ),
          const SizedBox(height: 25),
          NeonCard(
            child: Column(
              children: [
                const Text('⚽', style: TextStyle(fontSize: 90)),
                const Text(
                  'Ball',
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (i) {
                    return Container(
                      margin: const EdgeInsets.all(5),
                      width: 55,
                      height: 65,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(color: pink, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        i < chosen.length ? chosen[i] : '?',
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 25),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: letters.map((letter) {
                    return SizedBox(
                      width: 62,
                      height: 62,
                      child: ElevatedButton(
                        onPressed: () => addLetter(letter),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue,
                          foregroundColor: Colors.white,
                          shape: const CircleBorder(),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          letter,
                          style: const TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      chosen.clear();
                      message = '';
                    });
                  },
                  icon: const Icon(Icons.refresh),
                  label: Text(widget.bn ? 'আবার চেষ্টা করুন' : 'Reset'),
                ),
                TextButton.icon(
                  onPressed: () => say('B A L L, Ball', false),
                  icon: const Icon(Icons.volume_up),
                  label: Text(
                    widget.bn ? 'বানান শুনুন' : 'Hear spelling',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// MATCHING GAME
class MatchingGame extends StatefulWidget {
  final bool bn;

  const MatchingGame({super.key, required this.bn});

  @override
  State<MatchingGame> createState() => _MatchingGameState();
}

class _MatchingGameState extends State<MatchingGame> {
  final List<int> pairs = [0, 1, 2, 3, 4, 5];
  final List<String> gameWords = [
    'Apple', 'Ball', 'Cat', 'Dog', 'Fish', 'Grapes'
  ];
  final List<String> gameEmojis = [
    '🍎', '⚽', '🐱', '🐶', '🐟', '🍇'
  ];

  int? selectedPicture;
  int? selectedWord;
  int score = 0;
  final Set<int> matched = {};

  void match() {
    if (selectedPicture == null || selectedWord == null) return;

    setState(() {
      if (selectedPicture == selectedWord) {
        if (!matched.contains(selectedWord)) {
          matched.add(selectedWord!);
          score += 10;
        }
      }
      selectedPicture = null;
      selectedWord = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.bn ? 'ছবি মেলানোর খেলা' : 'Matching Game'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            widget.bn ? 'ছবি ও শব্দ মেলান' : 'Match pictures and words',
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          NeonCard(
            child: Column(
              children: [
                Text(
                  '⭐ $score XP',
                  style: const TextStyle(
                    color: Colors.amber,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'PICTURES',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 6,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    final active = selectedPicture == index;
                    return InkWell(
                      onTap: matched.contains(index)
                          ? null
                          : () {
                              setState(() => selectedPicture = index);
                              match();
                            },
                      child: Container(
                        decoration: BoxDecoration(
                          color: matched.contains(index)
                              ? Colors.green.withOpacity(0.3)
                              : active
                                  ? purple
                                  : cardColor,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: Colors.white54),
                        ),
                        child: Center(
                          child: Text(
                            gameEmojis[index],
                            style: const TextStyle(fontSize: 38),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 25),
                const Text(
                  'WORDS',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: List.generate(6, (index) {
                    return SizedBox(
                      width: 135,
                      child: OutlinedButton(
                        onPressed: matched.contains(index)
                            ? null
                            : () {
                                setState(() => selectedWord = index);
                                match();
                              },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: matched.contains(index)
                              ? Colors.green.withOpacity(0.3)
                              : selectedWord == index
                                  ? purple
                                  : cardColor,
                          side: const BorderSide(color: Colors.white54),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          gameWords[index],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 15),
                if (matched.length == 6)
                  Text(
                    widget.bn ? 'দারুণ! সব মিলেছে! 🎉' : 'Great! All matched! 🎉',
                    style: const TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      matched.clear();
                      score = 0;
                      selectedPicture = null;
                      selectedWord = null;
                    });
                  },
                  icon: const Icon(Icons.refresh),
                  label: Text(widget.bn ? 'আবার শুরু করুন' : 'Restart'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// REUSABLE WIDGETS

class NeonCard extends StatelessWidget {
  final Widget child;

  const NeonCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF21134F),
            Color(0xFF151D50),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: purple,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: purple.withOpacity(0.15),
            blurRadius: 18,
          ),
        ],
      ),
      child: child,
    );
  }
}

class Stat extends StatelessWidget {
  final String icon;
  final String label;
  final String value;

  const Stat({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: purple),
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12)),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HomeTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final Color color;
  final VoidCallback onTap;

  const HomeTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 175,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, color.withOpacity(0.55)],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 35)),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10),
            ),
            const SizedBox(height: 8),
            const Icon(Icons.arrow_circle_right, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

class GameTile extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const GameTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF21134F),
              Color(0xFF151D50),
            ],
          ),
          border: Border.all(color: pink),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 42)),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.play_circle_fill,
              size: 42,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
