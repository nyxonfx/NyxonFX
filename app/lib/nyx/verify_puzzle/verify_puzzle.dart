import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// What the user is connecting to, for the puzzle's word and its line
/// "Germany · VLESS-Reality · 34 ms". Every part is optional: without a
/// country the word is the app's name.
@immutable
class VerifyTarget {
  const VerifyTarget({this.country, this.protocol, this.pingMs, this.label});

  /// A two-letter ISO 3166-1 code, or null when the config does not say.
  final String? country;

  /// The protocol as shown, such as "VLESS-Reality".
  final String? protocol;

  /// The last ping in milliseconds; null or not positive for none.
  final int? pingMs;

  /// Shown instead of the country when there is none (the config's own
  /// name, "Fastest server (auto)").
  final String? label;
}

/// The script a puzzle's word is written in, which decides the decoy
/// letters and the reading direction.
enum VerifyScript { latin, persian, cyrillic }

/// The word shown with one letter missing: its letters in reading order
/// (grapheme clusters), and the script they are in.
@immutable
class VerifyWord {
  const VerifyWord(this.letters, this.script);

  /// The app's name, the word when the country is not known.
  static const app = VerifyWord([
    'N',
    'Y',
    'X',
    'O',
    'N',
    'F',
    'X',
  ], VerifyScript.latin);

  /// The longest word shown; a longer country name falls back to its
  /// English name, then to [app].
  static const maxLetters = 12;

  final List<String> letters;
  final VerifyScript script;

  /// Persian (and Arabic) reads right to left; the slot keeps its place in
  /// the word either way, as the letters are laid out in reading order.
  bool get rtl => script == VerifyScript.persian;

  String get text => letters.join();

  static final _letter = RegExp(r'\p{L}', unicode: true);
  static final _latin = RegExp(r'^[\p{Script=Latin}\s.&\-]+$', unicode: true);
  static final _arabic = RegExp(
    r'^[\p{Script=Arabic}\s\u200C]+$',
    unicode: true,
  );
  static final _cyrillic = RegExp(
    r'^[\p{Script=Cyrillic}\s\-]+$',
    unicode: true,
  );

  /// Whether [c] is a letter the slot can take (not a space or a dot).
  static bool isLetter(String c) => _letter.hasMatch(c);

  /// The word for a country's name as the app shows it ([localName]), or
  /// its English name ([englishName]) when the local name is in a script
  /// without decoys (Chinese, Bengali) or too long; [app] when neither fits.
  static VerifyWord of(String? localName, String? englishName) {
    for (final name in [localName, englishName]) {
      final w = _parse(name);
      if (w != null) return w;
    }
    return app;
  }

  static VerifyWord? _parse(String? name) {
    final n = (name ?? '').replaceAll('\u200C', ' ').trim();
    if (n.isEmpty) return null;
    final VerifyScript script;
    final String shown;
    if (_latin.hasMatch(n)) {
      script = VerifyScript.latin;
      shown = n.toUpperCase();
    } else if (_arabic.hasMatch(n)) {
      script = VerifyScript.persian;
      shown = n;
    } else if (_cyrillic.hasMatch(n)) {
      script = VerifyScript.cyrillic;
      shown = n.toUpperCase();
    } else {
      return null;
    }
    final letters = shown
        .replaceAll(RegExp(r'\s+'), ' ')
        .characters
        .toList(growable: false);
    if (letters.length > maxLetters || !letters.any(isLetter)) return null;
    return VerifyWord(List.unmodifiable(letters), script);
  }
}

/// One "Verify to connect" puzzle: [word] with the letter at [missing]
/// taken out, and [tiles] (that letter and decoys, shuffled) to drag into
/// its place. A wrong tile deals a new puzzle: another missing letter and
/// new decoys.
class VerifyPuzzle extends ChangeNotifier {
  VerifyPuzzle(this.word, {math.Random? random, this.tileCount = 3})
    : _random = random ?? math.Random.secure() {
    _deal();
  }

  final VerifyWord word;
  final int tileCount;
  final math.Random _random;

  int _missing = 0;
  List<String> _tiles = const [];
  bool _solved = false;
  int _misses = 0;

  /// The index in [word]'s letters that is missing.
  int get missing => _missing;
  String get answer => word.letters[_missing];
  List<String> get tiles => _tiles;
  bool get solved => _solved;

  /// Wrong tiles dropped so far; part of the tiles' keys, so a new deal
  /// rebuilds them.
  int get misses => _misses;

  static const _latin = 'ABCDEFGHIJKLMNOPRSTUVWXYZ';
  static const _persian = 'ابپتثجچحخدذرزژسشصطظعغفقکگلمنوهی';
  static const _cyrillic = 'АБВГДЕЖЗИКЛМНОПРСТУФХЦЧШЭЮЯ';

  /// Letters a decoy must not be, beside the answer: the ones that read
  /// as it (O and Q, alef with and without madda, the two yeh and kaf).
  static const _alike = <Set<String>>[
    {'O', 'Q', 'D', '0'},
    {'I', 'J', 'L', '1'},
    {'ا', 'آ', 'أ', 'إ'},
    {'ی', 'ي', 'ى', 'ئ'},
    {'ک', 'ك'},
    {'ه', 'ة', 'ۀ'},
    {'و', 'ؤ'},
    {'Е', 'Ё', 'Э'},
    {'И', 'Й'},
    {'Ш', 'Щ'},
  ];

  static Set<String> _alikeOf(String c) => {
    c,
    for (final s in _alike)
      if (s.contains(c)) ...s,
  };

  void _deal() {
    final slots = [
      for (final (i, c) in word.letters.indexed)
        if (VerifyWord.isLetter(c)) i,
    ];
    var next = slots[_random.nextInt(slots.length)];
    // A new deal takes out another letter when there is one.
    if (_tiles.isNotEmpty && slots.length > 1) {
      while (next == _missing) {
        next = slots[_random.nextInt(slots.length)];
      }
    }
    _missing = next;
    final answer = word.letters[_missing];
    final pool = switch (word.script) {
      VerifyScript.latin => _latin,
      VerifyScript.persian => _persian,
      VerifyScript.cyrillic => _cyrillic,
    }.characters.toList();
    final banned = _alikeOf(answer.toUpperCase());
    final decoys = <String>{};
    while (decoys.length < tileCount - 1) {
      final c = pool[_random.nextInt(pool.length)];
      if (!banned.contains(c)) decoys.add(c);
    }
    _tiles = List.unmodifiable([answer, ...decoys]..shuffle(_random));
  }

  /// The tile [letter] dropped in the slot: true when it is the missing
  /// letter; otherwise a new puzzle is dealt.
  bool drop(String letter) {
    if (_solved) return true;
    if (letter == answer) {
      _solved = true;
      notifyListeners();
      return true;
    }
    _misses++;
    _deal();
    notifyListeners();
    return false;
  }
}
