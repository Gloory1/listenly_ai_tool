class TtsVoice {
  final String name;
  final bool isMale;

  const TtsVoice(this.name, this.isMale);

  String get genderLabel => isMale ? 'Male' : 'Female';
}

class TtsVoiceConstants {
  // Female-leaning voices
  static const TtsVoice aoede = TtsVoice('Aoede', false);
  static const TtsVoice leda = TtsVoice('Leda', false);
  static const TtsVoice zephyr = TtsVoice('Zephyr', false);
  static const TtsVoice callirrhoe = TtsVoice('Callirrhoe', false);
  static const TtsVoice despina = TtsVoice('Despina', false);
  static const TtsVoice kore = TtsVoice('Kore', false);

  // Male-leaning voices
  static const TtsVoice puck = TtsVoice('Puck', true);
  static const TtsVoice charon = TtsVoice('Charon', true);
  static const TtsVoice fenrir = TtsVoice('Fenrir', true);
  static const TtsVoice orus = TtsVoice('Orus', true);
  static const TtsVoice algieba = TtsVoice('Algieba', true);

  /// All voices sorted: Males first, then Females
  static const List<TtsVoice> all = [
    puck,
    charon,
    fenrir,
    orus,
    algieba,
    aoede,
    leda,
    zephyr,
    callirrhoe,
    despina,
    kore,
  ];

  /// Assigns a unique voice name to each speaker name.
  static Map<String, String> assignVoices(List<String> speakerNames) {
    final Map<String, String> assignment = {};
    for (int i = 0; i < speakerNames.length; i++) {
      assignment[speakerNames[i]] = all[i % all.length].name;
    }
    return assignment;
  }

  static TtsVoice? findByName(String name) {
    try {
      return all.firstWhere((v) => v.name.toLowerCase() == name.toLowerCase());
    } catch (_) {
      return null;
    }
  }
}
