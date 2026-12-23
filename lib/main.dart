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
          NavigationDestination(icon: const Icon(Icons.home_rounded), label: widget.bn ? 'рж╣рзЛржо' : 'Home'),
          const NavigationDestination(icon: Icon(Icons.abc_rounded), label: 'AтАУZ'),
          NavigationDestination(icon: const Icon(Icons.numbers_rounded), label: widget.bn ? 'рж╕ржВржЦрзНржпрж╛' : 'Numbers'),
          NavigationDestination(icon: const Icon(Icons.sports_esports_rounded), label: widget.bn ? 'ржЦрзЗрж▓рж╛' : 'Games'),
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
      const Text('ЁЯР╝', style: TextStyle(fontSize: 38)),
      Expanded(child: Text(bn ? 'рж╣рзНржпрж╛рж▓рзЛ, ржЫрзЛржЯрзНржЯ рж╢рж┐ржХрзНрж╖рж╛рж░рзНржерзА!' : 'Hello, Little Learner!',
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900))),
      LangSwitch(bn: bn, changed: onLanguage),
    ]),
    const SizedBox(height: 16),
    NeonCard(child: Column(children: [
      const Panda(size: 118),
      const Text('Little Learner 3D', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w900,
        shadows: [Shadow(color: pink, blurRadius: 18)])),
      Text(bn ? 'рж╢рзЗржЦрзЛ тАв ржЦрзЗрж▓рзЛ тАв ржмржбрж╝ рж╣ржУ' : 'LEARN тАв PLAY тАв GROW',
        style: const TextStyle(color: Color(0xFFFFA9E9), letterSpacing: 1.5)),
      const SizedBox(height: 14),
      const Row(children: [
        Expanded(child: Stat(icon: 'тнР', label: 'Level 1', value: '120 XP')),
        SizedBox(width: 10),
        Expanded(child: Stat(icon: 'ЁЯПЖ', label: 'Points', value: '120')),
      ]),
    ])),
    const SizedBox(height: 20),
    Text(bn ? 'ржЖржЬ ржХрзА рж╢рж┐ржЦржмрзЗ?' : 'WHAT WILL YOU LEARN TODAY?',
      style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
    const SizedBox(height: 12),
    Row(children: [
      Expanded(child: Tile(icon: 'ЁЯФд', title: 'A to Z', sub: bn ? 'ржЕржХрзНрж╖рж░ ржУ ржмрж╛ржирж╛ржи' : 'Letters & spelling',
        colors: const [Color(0xFF8E35D9), Color(0xFF3E168D)], tap: () => go(1))),
      const SizedBox(width: 9),
      Expanded(child: Tile(icon: 'ЁЯФв', title: 'Numbers', sub: bn ? 'рж╕ржВржЦрзНржпрж╛ рж╢рзЗржЦрж╛' : 'Count & spell',
        colors: const [Color(0xFF087BC9), Color(0xFF142B91)], tap: () => go(2))),
      const SizedBox(width: 9),
      Expanded(child: Tile(icon: 'ЁЯОо', title: 'Games', sub: bn ? 'ржоржЬрж╛рж░ ржЦрзЗрж▓рж╛' : 'Play & learn',
        colors: const [Color(0xFFB52B9E), Color(0xFF5A168E)], tap: () => go(3))),
    ]),
    const SizedBox(height: 16),
    NeonCard(child: Text(bn ? 'ЁЯТб ржкрзНрж░рждрж┐ржжрж┐ржи ржПржХржЯрзБ ржПржХржЯрзБ ржХрж░рзЗ рж╢рж┐ржЦрж┐ред рждрзБржорж┐ ржкрж╛рж░ржмрзЗ!' :
      'ЁЯТб A little learning every day. You can do it!',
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
      _button('ржмрж╛ржВрж▓рж╛', bn, () => changed(true)),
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
const bangla = ['ржЖржкрзЗрж▓','ржмрж▓','ржмрж┐ржбрж╝рж╛рж▓','ржХрзБржХрзБрж░','рж╣рж╛рждрж┐','ржорж╛ржЫ','ржЖржЩрзБрж░','ржмрж╛ржбрж╝рж┐','ржЖржЗрж╕ржХрзНрж░рж┐ржо','ржЬрзБрж╕','ржШрзБржбрж╝рж┐','рж╕рж┐ржВрж╣','ржЪрж╛ржБржж','ржмрж╛рж╕рж╛','ржХржорж▓рж╛рж▓рзЗржмрзБ','ржЯрж┐ржпрж╝рж╛','рж░рж╛ржирж┐','ржЦрж░ржЧрзЛрж╢','рж╕рзВрж░рзНржп','ржмрж╛ржШ','ржЫрж╛рждрж╛','ржЧрж╛ржбрж╝рж┐','ржШржбрж╝рж┐','ржЬрж╛ржЗрж▓рзЛржлрзЛржи','ржЗржпрж╝рзЛ-ржЗржпрж╝рзЛ','ржЬрзЗржмрзНрж░рж╛'];
const emojis = ['ЁЯНО','тЪ╜','ЁЯР▒','ЁЯР╢','ЁЯРШ','ЁЯРа','ЁЯНЗ','ЁЯПа','ЁЯНж','ЁЯзГ','ЁЯкБ','ЁЯжБ','ЁЯМЩ','ЁЯк║','ЁЯНК','ЁЯжЬ','ЁЯСС','ЁЯР░','тШАя╕П','ЁЯРп','тШВя╕П','ЁЯЪР','тМЪ','ЁЯО╝','ЁЯкА','ЁЯжУ'];
const palette = [Color(0xFF8E35D9), Color(0xFF087BC9), Color(0xFFB52B9E), Color(0xFF253B9B)];

class AlphabetPage extends StatefulWidget {
  final bool bn;
  const AlphabetPage({super.key, required this.bn});
  @override
  State<AlphabetPage> createState() => _AlphabetPageState();
}
class _AlphabetPageState extends State<AlphabetPage> {
  int selected = 0;

  void selectLetter(int index) {
    setState(() => selected = index);
    final word = words[index];
    final spelling = word.replaceAll(' ', '').toUpperCase().split('').join(' - ');
    final message = widget.bn
        ? '${letters[index]} for $word. Spelling: $spelling. ${bangla[index]}'
        : '${letters[index]} for $word. Spelling: $spelling';
    say(message, widget.bn);
  }

  @override
  Widget build(BuildContext context) {
    final w = words[selected];
    return ListView(padding: const EdgeInsets.all(15), children: [
      Heading(title: 'A to Z', sub: widget.bn ? 'ржЫржмрж┐ ржжрзЗржЦрзЗ ржЕржХрзНрж╖рж░ ржУ ржмрж╛ржирж╛ржи рж╢рзЗржЦрзЛ' : 'Learn letters, words and spelling'),
      NeonCard(child: Column(children: [
        Row(children: [
          Text(letters[selected], style: const TextStyle(fontSize: 58, color: pink, fontWeight: FontWeight.w900)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(w.toUpperCase(), style: const TextStyle(fontSize: 22, color: Colors.amber, fontWeight: FontWeight.w900)),
            Text(w.replaceAll(' ', '').toUpperCase().split('').join(' - '), style: const TextStyle(fontSize: 11)),
            Text(widget.bn ? bangla[selected] : 'Tap speaker to listen',
              style: const TextStyle(color: Color(0xFFFF8EDC), fontSize: 16)),
          ])),
          Wiggle(emoji: emojis[selected], size: 76),
        ]),
        Align(alignment: Alignment.centerRight, child: FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: pink),
          onPressed: () => selectLetter(selected),
          icon: const Icon(Icons.volume_up), label: Text(widget.bn ? 'рж╢рзЛржирзЛ' : 'Listen'))),
      ])),
      const SizedBox(height: 13),
      GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: 26,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4,
          crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: .82),
        itemBuilder: (_, i) => GestureDetector(
          onTap: () => selectLetter(i),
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

  void selectNumber(int index) {
    setState(() => selected = index);
    final spelling = en[index].split('').join(' - ');
    final message = widget.bn
        ? '${bn[index]}. ${en[index]}. Spelling: $spelling'
        : '$index. ${en[index]}. Spelling: $spelling';
    say(message, widget.bn);
  }

  static const en = ['ZERO','ONE','TWO','THREE','FOUR','FIVE','SIX','SEVEN','EIGHT','NINE','TEN','ELEVEN','TWELVE','THIRTEEN','FOURTEEN','FIFTEEN','SIXTEEN','SEVENTEEN','EIGHTEEN','NINETEEN','TWENTY'];
  static const bn = ['рж╢рзВржирзНржп','ржПржХ','ржжрзБржЗ','рждрж┐ржи','ржЪрж╛рж░','ржкрж╛ржБржЪ','ржЫржпрж╝','рж╕рж╛ржд','ржЖржЯ','ржиржпрж╝','ржжрж╢','ржПржЧрж╛рж░рзЛ','ржмрж╛рж░рзЛ','рждрзЗрж░рзЛ','ржЪрзМржжрзНржж','ржкржирзЗрж░рзЛ','рж╖рзЛрж▓рзЛ','рж╕рждрзЗрж░рзЛ','ржЖржарж╛рж░рзЛ','ржЙржирж┐рж╢','ржмрж┐рж╢'];
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(15), children: [
    Heading(title: widget.bn ? 'рж╕ржВржЦрзНржпрж╛ рж╢рзЗржЦрж╛' : 'Numbers', sub: widget.bn ? 'рж╕ржВржЦрзНржпрж╛ ржжрзЗржЦрзЛ, ржмрж╛ржирж╛ржи рж╢рзЗржЦрзЛ' : 'Count, read and spell'),
    NeonCard(child: Row(children: [
      Text('$selected', style: const TextStyle(fontSize: 62, color: Color(0xFF5EDBFF), fontWeight: FontWeight.w900)),
      const SizedBox(width: 15),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(en[selected], style: const TextStyle(fontSize: 23, color: Colors.amber, fontWeight: FontWeight.w900)),
        Text(en[selected].split('').join(' - '), style: const TextStyle(fontSize: 11)),
        Text(widget.bn ? bn[selected] : 'Number $selected', style: const TextStyle(color: Color(0xFFFF8EDC))),
      ])),
      const Text('ЁЯФв', style: TextStyle(fontSize: 55)),
    ])),
    const SizedBox(height: 10),
    FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: blue),
      onPressed: () => say(widget.bn ? '${bn[selected]}, ${en[selected]}' :
        '$selected, ${en[selected]}. Spelling ${en[selected].split('').join(' ')}', widget.bn),
      icon: const Icon(Icons.volume_up), label: Text(widget.bn ? 'ржЙржЪрзНржЪрж╛рж░ржг рж╢рзЛржирзЛ' : 'Hear pronunciation')),
    const SizedBox(height: 12),
    GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: 21,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4,
        crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: 1.05),
      itemBuilder: (_, i) => GestureDetector(onTap: () => selectNumber(i),
        child: Container(decoration: BoxDecoration(
          gradient: LinearGradient(colors: selected == i ? [blue, purple] : [const Color(0xFF17205D), const Color(0xFF241052)]),
          borderRadius: BorderRadius.circular(14), border: Border.all(color: selected == i ? blue : const Color(0xFF6244A6))),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('$i', style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
            Text(widget.bn ? bn[i] : en[i], style: const TextStyle(fontSize: 9)),
          ]))),
    ),
    Text(widget.bn ? 'ржПржЗ рж╕ржВрж╕рзНржХрж░ржгрзЗ рзжтАУрзирзж ржкрж░рзНржпржирзНржд рж╕ржВржЦрзНржпрж╛ ржЖржЫрзЗред' : 'This version includes numbers 0тАУ20.',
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
      say(widget.bn ? 'рж╕рж╛ржмрж╛рж╢! рждрзБржорж┐ ржкрзЗрж░рзЗржЫ!' : 'Amazing! Great job!', widget.bn);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('тнР +10 XP тАФ Great job!')));
    } else {
      say(widget.bn ? 'ржЖржмрж╛рж░ ржЪрзЗрж╖рзНржЯрж╛ ржХрж░рзЛ' : 'Try again', widget.bn);
    }
  }
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(15), children: [
    Heading(title: 'Panda Games', sub: widget.bn ? 'ржЦрзЗрж▓рждрзЗ ржЦрзЗрж▓рждрзЗ рж╢рзЗржЦрзЛ' : 'Play, learn and earn stars'),
    NeonCard(child: Column(children: [
      AnimatedBuilder(animation: c, builder: (_, __) => Transform.translate(
        offset: Offset(0, -8 * c.value), child: const Text('ЁЯР╝', style: TextStyle(fontSize: 100)))),
      Text(widget.bn ? 'ржкрж╛ржирзНржбрж╛рж░ ржХрзБржЗржЬ!' : "Panda's Number Quiz!",
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      Text(widget.bn ? 'рж╕ржарж┐ржХ рж╕ржВржЦрзНржпрж╛ржЯрж┐ ржмрзЗржЫрзЗ ржирж╛ржУ: $answer' : 'Choose the number: $answer',
        style: const TextStyle(color: Color(0xFFFFB6EB))),
      const SizedBox(height: 8),
      Text('тнР $score XP', style: const TextStyle(color: Colors.amber, fontSize: 20, fontWeight: FontWeight.w900)),
      const SizedBox(height: 12),
      Wrap(spacing: 10, runSpacing: 10, children: options.map((n) => SizedBox(width: 105, height: 60,
        child: FilledButton(style: FilledButton.styleFrom(backgroundColor: n.isEven ? blue : pink),
          onPressed: () => choose(n), child: Text('$n', style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900))))).toList()),
    ])),
    const SizedBox(height: 13),
    Promo(icon: 'ЁЯФд', title: 'Spelling Fun', sub: widget.bn ? 'рж╢ржмрзНржжрзЗрж░ ржмрж╛ржирж╛ржи ржмрж▓рзЛ' : 'Spell the word',
      tap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SpellingFunPage(bn: widget.bn)))),
    Promo(icon: 'ЁЯзй', title: 'Matching Game', sub: widget.bn ? 'ржЫржмрж┐ ржУ рж╢ржмрзНржж ржорзЗрж▓рж╛ржУ' : 'Match pictures and words',
      tap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MatchingGamePage(bn: widget.bn)))),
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
      child: Text('ЁЯР╝', style: TextStyle(fontSize: widget.size))));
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
      child: Transform.rotate(angle: (c.value - .5) * .14,
        child: Transform.scale(scale: .96 + (c.value * .09),
          child: Text(widget.emoji, style: TextStyle(fontSize: widget.size))))));
}
class Promo extends StatelessWidget {
  final String icon, title, sub;
  final VoidCallback tap;
  const Promo({super.key, required this.icon, required this.title, required this.sub, required this.tap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: tap,
    borderRadius: BorderRadius.circular(18),
    child: Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF352064), Color(0xFF101C50)]),
        borderRadius: BorderRadius.circular(18), border: Border.all(color: pink.withOpacity(.7))),
      child: Row(children: [Text(icon, style: const TextStyle(fontSize: 38)), const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
          Text(sub, style: const TextStyle(color: Colors.white70)),
        ])), const Icon(Icons.play_circle_fill, color: Colors.white, size: 31)])),
  );
}

class SpellingFunPage extends StatefulWidget {
  final bool bn;
  const SpellingFunPage({super.key, required this.bn});
  @override
  State<SpellingFunPage> createState() => _SpellingFunPageState();
}

class _SpellingFunPageState extends State<SpellingFunPage> {
  static const items = [
    ['Apple', 'ЁЯНО', 'ржЖржкрзЗрж▓'], ['Ball', 'тЪ╜', 'ржмрж▓'], ['Cat', 'ЁЯР▒', 'ржмрж┐ржбрж╝рж╛рж▓'],
    ['Dog', 'ЁЯР╢', 'ржХрзБржХрзБрж░'], ['Fish', 'ЁЯРа', 'ржорж╛ржЫ'], ['Lion', 'ЁЯжБ', 'рж╕рж┐ржВрж╣'],
    ['Moon', 'ЁЯМЩ', 'ржЪрж╛ржБржж'], ['Tiger', 'ЁЯРп', 'ржмрж╛ржШ']
  ];
  int index = 0, score = 0;
  final List<String> entered = [];
  late List<String> choices;

  @override
  void initState() { super.initState(); _makeChoices(); }
  String get answer => items[index][0].toUpperCase();

  void _makeChoices() {
    final chars = answer.split('');
    final pool = <String>{...chars};
    for (final c in 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('')) {
      if (pool.length >= chars.length + 3) break;
      pool.add(c);
    }
    choices = pool.toList()..shuffle();
  }

  void _tapLetter(String letter) {
    if (entered.length >= answer.length) return;
    setState(() => entered.add(letter));
    if (entered.length == answer.length) {
      if (entered.join() == answer) {
        setState(() => score += 10);
        say(widget.bn ? 'рж╕рж╛ржмрж╛рж╢! ${items[index][2]} ржмрж╛ржирж╛ржи ржарж┐ржХ рж╣ржпрж╝рзЗржЫрзЗред' :
          'Excellent! ${items[index][0]}. Spelling ${answer.split('').join(' ')}', widget.bn);
        Future.delayed(const Duration(milliseconds: 900), () {
          if (!mounted) return;
          setState(() { index = (index + 1) % items.length; entered.clear(); _makeChoices(); });
        });
      } else {
        say(widget.bn ? 'ржЖржмрж╛рж░ ржЪрзЗрж╖рзНржЯрж╛ ржХрж░рзЛред' : 'Try again.', widget.bn);
        Future.delayed(const Duration(milliseconds: 700), () {
          if (mounted) setState(() => entered.clear());
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.bn ? 'ржмрж╛ржирж╛ржи рж╢рзЗржЦрж╛рж░ ржЦрзЗрж▓рж╛' : 'Spelling Fun')),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      Heading(title: widget.bn ? 'рж╢ржмрзНржжрзЗрж░ ржмрж╛ржирж╛ржи рж╕рж╛ржЬрж╛ржУ' : 'Spell the word',
        sub: widget.bn ? 'ржЕржХрзНрж╖рж░ржЧрзБрж▓рзЛ рж╕ржарж┐ржХ ржХрзНрж░ржорзЗ ржЪрж╛ржкрзЛ' : 'Tap the letters in the correct order'),
      NeonCard(child: Column(children: [
        Wiggle(emoji: items[index][1], size: 92),
        const SizedBox(height: 8),
        Text(widget.bn ? items[index][2] : items[index][0],
          style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: Colors.amber)),
        Text('тнР $score XP', style: const TextStyle(color: Colors.amber, fontSize: 18)),
        const SizedBox(height: 18),
        Wrap(alignment: WrapAlignment.center, spacing: 7, children: List.generate(answer.length, (i) =>
          Container(width: 39, height: 48, alignment: Alignment.center,
            decoration: BoxDecoration(color: const Color(0xFF0D1646), borderRadius: BorderRadius.circular(9),
              border: Border.all(color: pink)),
            child: Text(i < entered.length ? entered[i] : '?',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900))))),
        const SizedBox(height: 18),
        Wrap(alignment: WrapAlignment.center, spacing: 9, runSpacing: 9, children: choices.map((letter) =>
          SizedBox(width: 48, height: 48, child: FilledButton(
            style: FilledButton.styleFrom(backgroundColor: blue, padding: EdgeInsets.zero),
            onPressed: () => _tapLetter(letter),
            child: Text(letter, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
          ))).toList()),
        const SizedBox(height: 12),
        OutlinedButton.icon(onPressed: () => setState(entered.clear),
          icon: const Icon(Icons.refresh), label: Text(widget.bn ? 'ржЖржмрж╛рж░ рж╢рзБрж░рзБ' : 'Reset')),
        TextButton.icon(onPressed: () => say('${items[index][0]}. ${answer.split('').join(' - ')}', false),
          icon: const Icon(Icons.volume_up), label: Text(widget.bn ? 'ржмрж╛ржирж╛ржи рж╢рзЛржирзЛ' : 'Hear spelling')),
      ])),
    ]),
  );
}

class MatchingGamePage extends StatefulWidget {
  final bool bn;
  const MatchingGamePage({super.key, required this.bn});
  @override
  State<MatchingGamePage> createState() => _MatchingGamePageState();
}

class _MatchingGamePageState extends State<MatchingGamePage> {
  static const pairs = [
    ['ЁЯНО', 'Apple', 'ржЖржкрзЗрж▓'], ['тЪ╜', 'Ball', 'ржмрж▓'], ['ЁЯР▒', 'Cat', 'ржмрж┐ржбрж╝рж╛рж▓'],
    ['ЁЯР╢', 'Dog', 'ржХрзБржХрзБрж░'], ['ЁЯРа', 'Fish', 'ржорж╛ржЫ'], ['ЁЯНЗ', 'Grapes', 'ржЖржЩрзБрж░']
  ];
  int? selectedPicture, selectedWord;
  final Set<int> matched = {};
  int score = 0;

  void _check() {
    if (selectedPicture == null || selectedWord == null) return;
    if (selectedPicture == selectedWord) {
      setState(() { matched.add(selectedPicture!); score += 10; });
      say(widget.bn ? 'ржЦрзБржм ржнрж╛рж▓рзЛ! ржорж┐рж▓рзЗржЫрзЗред' : 'Great match!', widget.bn);
    } else {
      say(widget.bn ? 'ржорзЗрж▓рзЗржирж┐, ржЖржмрж╛рж░ ржЪрзЗрж╖рзНржЯрж╛ ржХрж░рзЛред' : 'Not a match. Try again.', widget.bn);
    }
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() { selectedPicture = null; selectedWord = null; });
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.bn ? 'ржорж┐рж▓ ржЦрзЛржБржЬрж╛рж░ ржЦрзЗрж▓рж╛' : 'Matching Game')),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      Heading(title: widget.bn ? 'ржЫржмрж┐ ржУ рж╢ржмрзНржж ржорзЗрж▓рж╛ржУ' : 'Match pictures and words',
        sub: widget.bn ? 'ржПржХржЯрж┐ ржЫржмрж┐ ржУ рждрж╛рж░ рж╕ржарж┐ржХ рж╢ржмрзНржж ржмрзЗржЫрзЗ ржирж╛ржУ' : 'Choose a picture and its matching word'),
      NeonCard(child: Column(children: [
        Text('тнР $score XP', style: const TextStyle(color: Colors.amber, fontSize: 20, fontWeight: FontWeight.w900)),
        const SizedBox(height: 12),
        const Text('PICTURES', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
        Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 8, children: List.generate(pairs.length, (i) =>
          SizedBox(width: 82, height: 72, child: OutlinedButton(
            style: OutlinedButton.styleFrom(backgroundColor: matched.contains(i) ? Colors.green.withOpacity(.25) :
              selectedPicture == i ? pink.withOpacity(.35) : const Color(0xFF111A50)),
            onPressed: matched.contains(i) ? null : () { setState(() => selectedPicture = i); _check(); },
            child: Text(pairs[i][0], style: const TextStyle(fontSize: 29)),
          )))),
        const SizedBox(height: 18),
        const Text('WORDS', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
        Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 8, children: List.generate(pairs.length, (i) =>
          SizedBox(width: 95, height: 48, child: OutlinedButton(
            style: OutlinedButton.styleFrom(backgroundColor: matched.contains(i) ? Colors.green.withOpacity(.25) :
              selectedWord == i ? blue.withOpacity(.4) : const Color(0xFF111A50)),
            onPressed: matched.contains(i) ? null : () { setState(() => selectedWord = i); _check(); },
            child: Text(widget.bn ? pairs[i][2] : pairs[i][1],
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          )))),
        const SizedBox(height: 12),
        if (matched.length == pairs.length)
          FilledButton(onPressed: () => setState(() { matched.clear(); score = 0; }),
            child: Text(widget.bn ? 'ржЖржмрж╛рж░ ржЦрзЗрж▓рзЛ' : 'Play again')),
      ])),
    ]),
  );
}
