class ReciterAudioEditionEntity {
  final String identifier;
  final String language;
  final String arabText;
  final String englishName;
  final String format;
  final String type;
  final String direction;

  const ReciterAudioEditionEntity({
    required this.identifier,
    required this.language,
    required this.arabText,
    required this.englishName,
    required this.format,
    required this.type,
    required this.direction,
  });
}
