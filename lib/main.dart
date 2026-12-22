import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() => runApp(const LittleLearnerApp());

const bg = Color(0xFF08051F);
const purple = Color(0xFF874BFF);
const pink = Color(0xFFFF3FCB);
const blue = Color(0xFF268BFF);
final FlutterTts tts = FlutterTts();

Future<void> say(String text, bool bn) async {
  try {
    await tts.stop();
    await tts.setLanguage(bn ? 'bn-IN' : 'en-US');
    await tts.setSpeechRate(.42);
    await tts.setPitch(1.08);
    await tts.speak(text);
  } catch (_) {}
}

class LittleLearnerApp extends StatefulWidget {
  const LittleLearnerApp({super.key});
  @override
  State<LittleLearnerApp> createState() => _LittleLearnerAppState();
}

class _LittleLearnerAppState extends State<LittleLearnerApp> {
  bool bn = false;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Little Learner 3D',
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: Brightness.dark),
      useMaterial3: true,
    ),
    home: MainScreen(bn: bn, onLanguage: (v) => setState(() => bn = v)),
  );
}

class MainScreen extends StatefulWidget {
  final bool bn;
  final ValueChanged<bool> onLanguage;
  const MainScreen({super.key, required this.bn, required this.onLanguage});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(bn: widget.bn, onLanguage: widget.onLanguage, go: (v) => setState(() => tab = v)),
      AlphabetPage(bn: widget.bn),
      NumbersPage(bn: widget.bn),
      PandaGamePage(bn: widget.bn),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF100A32),
        indicatorColor: pink.withOpacity(.25),
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_rounded), label: widget.bn ? 'হোম' : 'Home'),
          const NavigationDestination(icon: Icon(Icons.abc_rounded), label: 'A–Z'),
          NavigationDestination(icon: const Icon(Icons.numbers_rounded), label: widget.bn ? 'সংখ্যা' : 'Numbers'),
          NavigationDestination(icon: const Icon(Icons.sports_esports_rounded), label: widget.bn ? 'খেলা' : 'Games'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final bool bn;
  final ValueChanged<bool> onLanguage;
  final ValueChanged<int> go;
  const HomePage({super.key, required this.bn, required this.onLanguage, required this.go});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    Row(children: [
      const Text('🐼', style: TextStyle(fontSize: 38)),
      Expanded(child: Text(bn ? 'হ্যালো, ছোট্ট শিক্ষার্থী!' : 'Hello, Little Learner!',
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900))),
      LangSwitch(bn: bn, changed: onLanguage),
    ]),
    const SizedBox(height: 16),
    NeonCard(child: Column(children: [
      const Panda(size: 118),
      const Text('Little Learner 3D', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w900,
        shadows: [Shadow(color: pink, blurRadius: 18)])),
      Text(bn ? 'শেখো • খেলো • বড় হও' : 'LEARN • PLAY • GROW',
        style: const TextStyle(color: Color(0xFFFFA9E9), letterSpacing: 1.5)),
      const SizedBox(height: 14),
      const Row(children: [
        Expanded(child: Stat(icon: '⭐', label: 'Level 1', value: '120 XP')),
        SizedBox(width: 10),
        Expanded(child: Stat(icon: '🏆', label: 'Points', value: '120')),
      ]),
    ])),
    const SizedBox(height: 20),
    Text(bn ? 'আজ কী শিখবে?' : 'WHAT WILL YOU LEARN TODAY?',
      style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
    const SizedBox(height: 12),
    Row(children: [
      Expanded(child: Tile(icon: '🔤', title: 'A to Z', sub: bn ? 'অক্ষর ও বানান' : 'Letters & spelling',
        colors: const [Color(0xFF8E35D9), Color(0xFF3E168D)], tap: () => go(1))),
      const SizedBox(width: 9),
      Expanded(child: Tile(icon: '🔢', title: 'Numbers', sub: bn ? 'সংখ্যা শেখা' : 'Count & spell',
        colors: const [Color(0xFF087BC9), Color(0xFF142B91)], tap: () => go(2))),
      const SizedBox(width: 9),
      Expanded(child: Tile(icon: '🎮', title: 'Games', sub: bn ? 'মজার খেলা' : 'Play & learn',
        colors: const [Color(0xFFB52B9E), Color(0xFF5A168E)], tap: () => go(3))),
    ]),
    const SizedBox(height: 16),
    NeonCard(child: Text(bn ? '💡 প্রতিদিন একটু একটু করে শিখি। তুমি পারবে!' :
      '💡 A little learning every day. You can do it!',
      style: const TextStyle(fontWeight: FontWeight.bold))),
  ]);
}

class LangSwitch extends StatelessWidget {
  final bool bn;
  final ValueChanged<bool> changed;
  const LangSwitch({super.key, required this.bn, required this.changed});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(color: const Color(0xFF1B124D), borderRadius: BorderRadius.circular(24),
      border: Border.all(color: purple)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      _button('EN', !bn, () => changed(false)),
      _button('বাংলা', bn, () => changed(true)),
    ]),
  );
  Widget _button(String s, bool active, VoidCallback tap) => GestureDetector(
    onTap: tap,
    child: Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
      decoration: BoxDecoration(
        gradient: active ? const LinearGradient(colors: [blue, pink]) : null,
        borderRadius: BorderRadius.circular(20)),
      child: Text(s, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 11))),
  );
}

const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
const words = ['Apple','Ball','Cat','Dog','Elephant','Fish','Grapes','House','Ice cream','Juice','Kite','Lion','Moon','Nest','Orange','Parrot','Queen','Rabbit','Sun','Tiger','Umbrella','Van','Watch','Xylophone','Yo-yo','Zebra'];
const bangla = ['আপেল','বল','বিড়াল','কুকুর','হাতি','মাছ','আঙুর','বাড়ি','আইসক্রিম','জুস','ঘুড়ি','সিংহ','চাঁদ','বাসা','কমলালেবু','টিয়া','রানি','খরগোশ','সূর্য','বাঘ','ছাতা','গাড়ি','ঘড়ি','জাইলোফোন','ইয়ো-ইয়ো','জেব্রা'];
const emojis = ['🍎','⚽','🐱','🐶','🐘','🐠','🍇','🏠','🍦','🧃','🪁','🦁','🌙','🪺','🍊','🦜','👑','🐰','☀️','🐯','☂️','🚐','⌚','🎼','🪀','🦓'];
const palette = [Color(0xFF8E35D9), Color(0xFF087BC9), Color(0xFFB52B9E), Color(0xFF253B9B)];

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
    final w = words[selected];
    return ListView(padding: const EdgeInsets.all(15), children: [
      Heading(title: 'A to Z', sub: widget.bn ? 'ছবি দেখে অক্ষর ও বানান শেখো' : 'Learn letters, words and spelling'),
      NeonCard(child: Column(children: [
        Row(children: [
          Text(letters[selected], style: const TextStyle(fontSize: 58, color: pink, fontWeight: FontWeight.w900)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(w.toUpperCase(), style: const TextStyle(fontSize: 22, color: Colors.amber, fontWeight: FontWeight.w900)),
            Text(w.toUpperCase().split('').join(' - '), style: const TextStyle(fontSize: 11)),
            Text(widget.bn ? bangla[selected] : 'Tap speaker to listen',
              style: const TextStyle(color: Color(0xFFFF8EDC), fontSize: 16)),
          ])),
          Wiggle(emoji: emojis[selected], size: 76),
        ]),
        Align(alignment: Alignment.centerRight, child: FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: pink),
          onPressed: () => say(widget.bn ? '${letters[selected]}, $w, ${bangla[selected]}' :
            '${letters[selected]} for $w. Spelling: ${w.split('').join(' ')}', widget.bn),
          icon: const Icon(Icons.volume_up), label: Text(widget.bn ? 'শোনো' : 'Listen'))),
      ])),
      const SizedBox(height: 13),
      GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: 26,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4,
          crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: .82),
        itemBuilder: (_, i) => GestureDetector(
          onTap: () => setState(() => selected = i),
          child: Container(decoration: BoxDecoration(
            gradient: LinearGradient(colors: selected == i ? [pink, purple] : [const Color(0xFF20145B), const Color(0xFF101C50)]),
            borderRadius: BorderRadius.circular(15), border: Border.all(color: selected == i ? pink : const Color(0xFF6042A6))),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(emojis[i], style: const TextStyle(fontSize: 25)),
              Text(letters[i], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
              Text(words[i], maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 9)),
            ])),
        )),
    ]);
  }
}

class NumbersPage extends StatefulWidget {
  final bool bn;
  const NumbersPage({super.key, required this.bn});
  @override
  State<NumbersPage> createState() => _NumbersPageState();
}
class _NumbersPageState extends State<NumbersPage> {
  int selected = 5;
  static const en = ['ZERO','ONE','TWO','THREE','FOUR','FIVE','SIX','SEVEN','EIGHT','NINE','TEN','ELEVEN','TWELVE','THIRTEEN','FOURTEEN','FIFTEEN','SIXTEEN','SEVENTEEN','EIGHTEEN','NINETEEN','TWENTY'];
  static const bn = ['শূন্য','এক','দুই','তিন','চার','পাঁচ','ছয়','সাত','আট','নয়','দশ','এগারো','বারো','তেরো','চৌদ্দ','পনেরো','ষোলো','সতেরো','আঠারো','উনিশ','বিশ'];
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(15), children: [
    Heading(title: widget.bn ? 'সংখ্যা শেখা' : 'Numbers', sub: widget.bn ? 'সংখ্যা দেখো, বানান শেখো' : 'Count, read and spell'),
    NeonCard(child: Row(children: [
      Text('$selected', style: const TextStyle(fontSize: 62, color: Color(0xFF5EDBFF), fontWeight: FontWeight.w900)),
      const SizedBox(width: 15),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(en[selected], style: const TextStyle(fontSize: 23, color: Colors.amber, fontWeight: FontWeight.w900)),
        Text(en[selected].split('').join(' - '), style: const TextStyle(fontSize: 11)),
        Text(widget.bn ? bn[selected] : 'Number $selected', style: const TextStyle(color: Color(0xFFFF8EDC))),
      ])),
      const Text('🔢', style: TextStyle(fontSize: 55)),
    ])),
    const SizedBox(height: 10),
    FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: blue),
      onPressed: () => say(widget.bn ? '${bn[selected]}, ${en[selected]}' :
        '$selected, ${en[selected]}. Spelling ${en[selected].split('').join(' ')}', widget.bn),
      icon: const Icon(Icons.volume_up), label: Text(widget.bn ? 'উচ্চারণ শোনো' : 'Hear pronunciation')),
    const SizedBox(height: 12),
    GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: 21,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4,
        crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: 1.05),
      itemBuilder: (_, i) => GestureDetector(onTap: () => setState(() => selected = i),
        child: Container(decoration: BoxDecoration(
          gradient: LinearGradient(colors: selected == i ? [blue, purple] : [const Color(0xFF17205D), const Color(0xFF241052)]),
          borderRadius: BorderRadius.circular(14), border: Border.all(color: selected == i ? blue : const Color(0xFF6244A6))),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('$i', style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
            Text(widget.bn ? bn[i] : en[i], style: const TextStyle(fontSize: 9)),
          ]))),
    ),
    Text(widget.bn ? 'এই সংস্করণে ০–২০ পর্যন্ত সংখ্যা আছে।' : 'This version includes numbers 0–20.',
      style: const TextStyle(color: Colors.white54, fontSize: 11)),
  ]);
}

class PandaGamePage extends StatefulWidget {
  final bool bn;
  const PandaGamePage({super.key, required this.bn});
  @override
  State<PandaGamePage> createState() => _PandaGamePageState();
}
class _PandaGamePageState extends State<PandaGamePage> with SingleTickerProviderStateMixin {
  int score = 0, round = 0, answer = 2;
  List<int> options = [2, 4, 6, 8];
  late final AnimationController c;
  @override
  void initState() { super.initState(); c = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..repeat(reverse: true); }
  @override
  void dispose() { c.dispose(); super.dispose(); }
  void next() {
    answer = (round * 3 + 2) % 10;
    options = [answer, (answer + 2) % 10, (answer + 5) % 10, (answer + 7) % 10]..shuffle();
  }
  void choose(int n) {
    if (n == answer) {
      setState(() { score += 10; round++; next(); });
      say(widget.bn ? 'সাবাশ! তুমি পেরেছ!' : 'Amazing! Great job!', widget.bn);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('⭐ +10 XP — Great job!')));
    } else {
      say(widget.bn ? 'আবার চেষ্টা করো' : 'Try again', widget.bn);
    }
  }
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(15), children: [
    Heading(title: 'Panda Games', sub: widget.bn ? 'খেলতে খেলতে শেখো' : 'Play, learn and earn stars'),
    NeonCard(child: Column(children: [
      AnimatedBuilder(animation: c, builder: (_, __) => Transform.translate(
        offset: Offset(0, -8 * c.value), child: const Text('🐼', style: TextStyle(fontSize: 100)))),
      Text(widget.bn ? 'পান্ডার কুইজ!' : "Panda's Number Quiz!",
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      Text(widget.bn ? 'সঠিক সংখ্যাটি বেছে নাও: $answer' : 'Choose the number: $answer',
        style: const TextStyle(color: Color(0xFFFFB6EB))),
      const SizedBox(height: 8),
      Text('⭐ $score XP', style: const TextStyle(color: Colors.amber, fontSize: 20, fontWeight: FontWeight.w900)),
      const SizedBox(height: 12),
      Wrap(spacing: 10, runSpacing: 10, children: options.map((n) => SizedBox(width: 105, height: 60,
        child: FilledButton(style: FilledButton.styleFrom(backgroundColor: n.isEven ? blue : pink),
          onPressed: () => choose(n), child: Text('$n', style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900))))).toList()),
    ])),
    const SizedBox(height: 13),
    Promo(icon: '🔤', title: 'Spelling Fun', sub: widget.bn ? 'শব্দের বানান বলো' : 'Spell the word'),
    Promo(icon: '🧩', title: 'Matching Game', sub: widget.bn ? 'ছবি ও শব্দ মেলাও' : 'Match pictures and words'),
  ]);
}

class Heading extends StatelessWidget {
  final String title, sub;
  const Heading({super.key, required this.title, required this.sub});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 14),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
      Text(sub, style: const TextStyle(color: Colors.white60)),
    ]));
}
class NeonCard extends StatelessWidget {
  final Widget child;
  const NeonCard({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [Color(0xFF241052), Color(0xFF101B50)]),
      borderRadius: BorderRadius.circular(23), border: Border.all(color: const Color(0xFF9B52E8)),
      boxShadow: [BoxShadow(color: purple.withOpacity(.2), blurRadius: 16)]),
    child: child);
}
class Stat extends StatelessWidget {
  final String icon, label, value;
  const Stat({super.key, required this.icon, required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(9),
    decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(14), border: Border.all(color: purple)),
    child: Row(children: [Text(icon, style: const TextStyle(fontSize: 24)), const SizedBox(width: 7),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.white70)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w900)),
      ]))]));
}
class Tile extends StatelessWidget {
  final String icon, title, sub;
  final List<Color> colors;
  final VoidCallback tap;
  const Tile({super.key, required this.icon, required this.title, required this.sub, required this.colors, required this.tap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: tap,
    child: Container(height: 140, padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(17), border: Border.all(color: Colors.white24)),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(icon, style: const TextStyle(fontSize: 33)),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        Text(sub, textAlign: TextAlign.center, style: const TextStyle(fontSize: 9, color: Colors.white70)),
        const Icon(Icons.arrow_circle_right, size: 19),
      ])));
}
class Panda extends StatefulWidget {
  final double size;
  const Panda({super.key, required this.size});
  @override
  State<Panda> createState() => _PandaState();
}
class _PandaState extends State<Panda> with SingleTickerProviderStateMixin {
  late final AnimationController c;
  @override
  void initState() { super.initState(); c = AnimationController(vsync: this, duration: const Duration(milliseconds: 850))..repeat(reverse: true); }
  @override
  void dispose() { c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: c, builder: (_, __) =>
    Transform.translate(offset: Offset(0, -8 * c.value),
      child: Text('🐼', style: TextStyle(fontSize: widget.size))));
}
class Wiggle extends StatefulWidget {
  final String emoji;
  final double size;
  const Wiggle({super.key, required this.emoji, required this.size});
  @override
  State<Wiggle> createState() => _WiggleState();
}
class _WiggleState extends State<Wiggle> with SingleTickerProviderStateMixin {
  late final AnimationController c;
  @override
  void initState() { super.initState(); c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat(reverse: true); }
  @override
  void dispose() { c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: c, builder: (_, __) =>
    Transform.translate(offset: Offset(0, -5 * c.value),
      child: Transform.rotate(angle: (c.value - .5) * .1,
        child: Text(widget.emoji, style: TextStyle(fontSize: widget.size)))));
}
class Promo extends StatelessWidget {
  final String icon, title, sub;
  const Promo({super.key, required this.icon, required this.title, required this.sub});
  @override
  Widget build(BuildContext context) => Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF352064), Color(0xFF101C50)]),
      borderRadius: BorderRadius.circular(18), border: Border.all(color: pink.withOpacity(.7))),
    child: Row(children: [Text(icon, style: const TextStyle(fontSize: 38)), const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        Text(sub, style: const TextStyle(color: Colors.white70)),
      ])), const Icon(Icons.play_circle_fill, color: Colors.white, size: 31)]));
}
