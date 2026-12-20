import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() => runApp(const LittleLearnerApp());

const purple = Color(0xFF6557D9);
const ink = Color(0xFF28234A);
final FlutterTts learnerTts = FlutterTts();

Future<void> speakLearning(String text, {required bool bengali}) async {
  try {
    await learnerTts.stop();
    await learnerTts.setLanguage(bengali ? 'bn-IN' : 'en-US');
    await learnerTts.setSpeechRate(0.42);
    await learnerTts.setPitch(1.08);
    await learnerTts.speak(text);
  } catch (_) {
    // Voice availability depends on the Android device's installed TTS engine.
  }
}

class LittleLearnerApp extends StatefulWidget {
  const LittleLearnerApp({super.key});
  @override
  State<LittleLearnerApp> createState() => _LittleLearnerAppState();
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
        onLanguageChanged: (value) => setState(() => bengali = value),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final bool bengali;
  final ValueChanged<bool> onLanguageChanged;
  const HomePage({super.key, required this.bengali, required this.onLanguageChanged});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String t(String en, String bn) => widget.bengali ? bn : en;

  @override
  Widget build(BuildContext context) {
    final pages = [
      AlphabetScreen(bengali: widget.bengali),
      NumbersScreen(bengali: widget.bengali),
      SpellingGameScreen(bengali: widget.bengali),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFE7A3),
        title: const Text('🌈 Little Learner 3D', style: TextStyle(fontWeight: FontWeight.w900, color: ink)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: false, label: Text('EN')),
                ButtonSegment(value: true, label: Text('বাং')),
              ],
              selected: {widget.bengali},
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
          )
        ],
      ),
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.abc_rounded), label: t('A to Z', 'অ আ ক খ')),
          NavigationDestination(icon: const Icon(Icons.onetwothree_rounded), label: t('Numbers', 'সংখ্যা')),
          NavigationDestination(icon: const Icon(Icons.extension_rounded), label: t('Game', 'খেলা')),
        ],
      ),
    );
  }
}

const alphabetWords = <String, String>{
  'A':'Apple','B':'Ball','C':'Cat','D':'Dog','E':'Elephant','F':'Fish',
  'G':'Grapes','H':'House','I':'Ice cream','J':'Juice','K':'Kite','L':'Lion',
  'M':'Moon','N':'Nest','O':'Orange','P':'Parrot','Q':'Queen','R':'Rabbit',
  'S':'Sun','T':'Tiger','U':'Umbrella','V':'Van','W':'Watch','X':'Xylophone',
  'Y':'Yo-yo','Z':'Zebra'
};
const alphabetBn = <String, String>{
  'A':'আপেল','B':'বল','C':'বিড়াল','D':'কুকুর','E':'হাতি','F':'মাছ',
  'G':'আঙুর','H':'বাড়ি','I':'আইসক্রিম','J':'জুস','K':'ঘুড়ি','L':'সিংহ',
  'M':'চাঁদ','N':'বাসা','O':'কমলালেবু','P':'টিয়া','Q':'রানি','R':'খরগোশ',
  'S':'সূর্য','T':'বাঘ','U':'ছাতা','V':'ভ্যান','W':'ঘড়ি','X':'জাইলোফোন',
  'Y':'ইয়ো-ইয়ো','Z':'জেব্রা'
};

class AlphabetScreen extends StatelessWidget {
  final bool bengali;
  const AlphabetScreen({super.key, required this.bengali});
  @override
  Widget build(BuildContext context) {
    final letters = alphabetWords.keys.toList();
    return Column(children: [
      SectionIntro(
        title: bengali ? 'চলো A থেকে Z শিখি!' : 'Let’s learn A to Z!',
        subtitle: bengali ? 'একটি অক্ষরে ট্যাপ করে শেখো' : 'Tap a card to learn a letter',
        emoji: '🔤',
      ),
      Expanded(child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 18),
        itemCount: letters.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, mainAxisSpacing: 13, crossAxisSpacing: 13, childAspectRatio: .94),
        itemBuilder: (context, i) {
          final letter = letters[i];
          final colors = [const Color(0xFFFF8A80), const Color(0xFF64C9B5), const Color(0xFFFFB74D), const Color(0xFF7986CB), const Color(0xFF81C784), const Color(0xFFBA68C8)];
          return GameCard(
            color: colors[i % colors.length],
            onTap: () {
              speakLearning(bengali ? '$letter, ${alphabetBn[letter]}' : '$letter for ${alphabetWords[letter]}', bengali: bengali);
              showDialog(context: context, builder: (_) => AlertDialog(
              title: Text('$letter is for ${alphabetWords[letter]}'),
              content: Text(bengali ? '$letter — ${alphabetBn[letter]}\n${alphabetWords[letter]}' : '$letter — ${alphabetWords[letter]}', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
              actions: [
                TextButton(onPressed: () => speakLearning(bengali ? '$letter, ${alphabetBn[letter]}' : '$letter for ${alphabetWords[letter]}', bengali: bengali), child: const Icon(Icons.volume_up_rounded)),
                TextButton(onPressed: () => Navigator.pop(context), child: Text(bengali ? 'বুঝেছি!' : 'Got it!'))
              ],
            ));
            },
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(letter, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(color: Colors.black26, blurRadius: 5, offset: Offset(2, 3))])),
              Text(bengali ? alphabetBn[letter]! : alphabetWords[letter]!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
            ]),
          );
        },
      ))
    ]);
  }
}

class NumbersScreen extends StatelessWidget {
  final bool bengali;
  const NumbersScreen({super.key, required this.bengali});
  @override
  Widget build(BuildContext context) => Column(children: [
    SectionIntro(
      title: bengali ? '১ থেকে ৩০০ পর্যন্ত সংখ্যা' : 'Numbers 1 to 300',
      subtitle: bengali ? 'সংখ্যায় ট্যাপ করে ইংরেজি বানান শেখো' : 'Tap a number to see its spelling',
      emoji: '🔢',
    ),
    Expanded(child: GridView.builder(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 18),
      itemCount: 300,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.2),
      itemBuilder: (context, i) {
        final n = i + 1;
        final color = Colors.primaries[i % Colors.primaries.length].shade300;
        return GameCard(color: color, onTap: () {
          speakLearning(numberWords(n), bengali: false);
          showDialog(context: context, builder: (_) => AlertDialog(
          title: Text('$n  •  ${numberWords(n)}'),
          content: Text(numberWords(n).toUpperCase().replaceAll(' ', '   '), textAlign: TextAlign.center, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900, letterSpacing: 1)),
          actions: [
            TextButton(onPressed: () => speakLearning(numberWords(n), bengali: false), child: const Icon(Icons.volume_up_rounded)),
            TextButton(onPressed: () => Navigator.pop(context), child: Text(bengali ? 'পরেরটি' : 'Next'))
          ],
        ));
        }, child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('$n', style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Colors.white)),
          Text(numberWords(n), textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
        ]));
      },
    ))
  ]);
}

String numberWords(int n) {
  const small = ['', 'one','two','three','four','five','six','seven','eight','nine','ten','eleven','twelve','thirteen','fourteen','fifteen','sixteen','seventeen','eighteen','nineteen'];
  const tens = ['', '', 'twenty','thirty','forty','fifty','sixty','seventy','eighty','ninety'];
  if (n < 20) return small[n];
  if (n < 100) return '${tens[n ~/ 10]}${n % 10 == 0 ? '' : '-${small[n % 10]}'}';
  final r = n % 100;
  return '${small[n ~/ 100]} hundred${r == 0 ? '' : ' ${numberWords(r)}'}';
}

class SpellingGameScreen extends StatefulWidget {
  final bool bengali;
  const SpellingGameScreen({super.key, required this.bengali});
  @override
  State<SpellingGameScreen> createState() => _SpellingGameScreenState();
}

class _SpellingGameScreenState extends State<SpellingGameScreen> {
  final random = Random();
  int number = 0, score = 0, question = 0;
  late List<int> options;
  @override
  void initState() { super.initState(); _newQuestion(); }
  void _newQuestion() {
    number = random.nextInt(20) + 1;
    options = [number];
    while (options.length < 4) {
      final v = random.nextInt(20) + 1;
      if (!options.contains(v)) options.add(v);
    }
    options.shuffle();
  }
  void _answer(int selected) {
    final correct = selected == number;
    if (correct) score++;
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text(correct ? '🎉 ${widget.bengali ? 'দারুণ!' : 'Well done!'}' : '😊 ${widget.bengali ? 'আবার চেষ্টা করো' : 'Try again'}'),
      content: Text(correct
        ? '${widget.bengali ? 'সঠিক বানান' : 'Correct spelling'}: ${numberWords(number).toUpperCase()}'
        : '${widget.bengali ? 'সঠিক উত্তর' : 'Correct answer'}: ${numberWords(number)}'),
      actions: [TextButton(onPressed: () { Navigator.pop(context); setState(() { question++; _newQuestion(); }); }, child: Text(widget.bengali ? 'পরের প্রশ্ন' : 'Next question'))],
    ));
  }
  @override
  Widget build(BuildContext context) => Center(child: SingleChildScrollView(
    padding: const EdgeInsets.all(22),
    child: Column(children: [
      Text(widget.bengali ? '🎮 বানান চ্যালেঞ্জ' : '🎮 Spelling Challenge', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: ink)),
      const SizedBox(height: 8),
      Text('${widget.bengali ? 'স্কোর' : 'Score'}: $score ⭐', style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 18),
      Text(widget.bengali ? 'সঠিক বানানটি বেছে নাও:' : 'Choose the correct spelling:', style: const TextStyle(fontSize: 18)),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 42, vertical: 18),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28), boxShadow: const [BoxShadow(color: Color(0x22352B75), blurRadius: 18, offset: Offset(0, 8))]),
        child: Text('$number', style: const TextStyle(fontSize: 72, fontWeight: FontWeight.w900, color: purple)),
      ),
      const SizedBox(height: 18),
      ...options.map((v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: SizedBox(width: double.infinity, child: FilledButton.tonal(
          style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), backgroundColor: Colors.white),
          onPressed: () => _answer(v),
          child: Text(numberWords(v).toUpperCase(), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, letterSpacing: 1)),
        )),
      )),
      const SizedBox(height: 12),
      Text(widget.bengali ? 'শেখো • খেলো • মনে রাখো' : 'Learn • Play • Remember', style: const TextStyle(color: Colors.black54)),
    ]),
  ));
}

class SectionIntro extends StatelessWidget {
  final String title, subtitle, emoji;
  const SectionIntro({super.key, required this.title, required this.subtitle, required this.emoji});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 17, 18, 12),
    child: Row(children: [
      Text(emoji, style: const TextStyle(fontSize: 38)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: ink)),
        Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54)),
      ])),
    ]),
  );
}

class GameCard extends StatefulWidget {
  final Color color;
  final Widget child;
  final VoidCallback onTap;
  const GameCard({super.key, required this.color, required this.child, required this.onTap});
  @override
  State<GameCard> createState() => _GameCardState();
}

class _GameCardState extends State<GameCard> {
  bool pressed = false;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTapDown: (_) => setState(() => pressed = true),
    onTapCancel: () => setState(() => pressed = false),
    onTapUp: (_) => setState(() => pressed = false),
    onTap: widget.onTap,
    child: AnimatedScale(
      scale: pressed ? 0.94 : 1,
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOutBack,
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()..setEntry(3, 2, 0.0015)..rotateX(pressed ? 0.035 : 0)..rotateY(pressed ? -0.035 : 0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23),
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [widget.color.withOpacity(.72), widget.color]),
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: const [BoxShadow(color: Color(0x33231D54), blurRadius: 8, offset: Offset(0, 5))],
          ),
          child: Center(child: widget.child),
        ),
      ),
    ),
  );
}
