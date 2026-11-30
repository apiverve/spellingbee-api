/// Response models for the Spelling Bee Generator API.

/// API Response wrapper.
class SpellingbeeResponse {
  final String status;
  final dynamic error;
  final SpellingbeeData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SpellingbeeResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SpellingbeeResponse.fromJson(Map<String, dynamic> json) => SpellingbeeResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SpellingbeeData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Spelling Bee Generator API.

class SpellingbeeData {
  String? centerLetter;
  List<String>? outerLetters;
  List<String>? allLetters;
  String? difficulty;
  num? wordCount;
  num? pangramCount;
  num? maxPoints;
  List<SpellingbeeDataWordsItem>? words;
  String? html;
  SpellingbeeDataImage? image;

  SpellingbeeData({
    this.centerLetter,
    this.outerLetters,
    this.allLetters,
    this.difficulty,
    this.wordCount,
    this.pangramCount,
    this.maxPoints,
    this.words,
    this.html,
    this.image,
  });

  factory SpellingbeeData.fromJson(Map<String, dynamic> json) => SpellingbeeData(
      centerLetter: json['centerLetter'],
      outerLetters: (json['outerLetters'] as List?)?.cast<String>(),
      allLetters: (json['allLetters'] as List?)?.cast<String>(),
      difficulty: json['difficulty'],
      wordCount: json['wordCount'],
      pangramCount: json['pangramCount'],
      maxPoints: json['maxPoints'],
      words: (json['words'] as List?)?.map((e) => SpellingbeeDataWordsItem.fromJson(e)).toList(),
      html: json['html'],
      image: json['image'] != null ? SpellingbeeDataImage.fromJson(json['image']) : null,
    );
}

class SpellingbeeDataWordsItem {
  String? word;
  num? points;
  bool? isPangram;

  SpellingbeeDataWordsItem({
    this.word,
    this.points,
    this.isPangram,
  });

  factory SpellingbeeDataWordsItem.fromJson(Map<String, dynamic> json) => SpellingbeeDataWordsItem(
      word: json['word'],
      points: json['points'],
      isPangram: json['isPangram'],
    );
}

class SpellingbeeDataImage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  SpellingbeeDataImage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory SpellingbeeDataImage.fromJson(Map<String, dynamic> json) => SpellingbeeDataImage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class SpellingbeeRequest {
  String? difficulty;
  bool? image;

  SpellingbeeRequest({
    this.difficulty,
    this.image,
  });

  Map<String, dynamic> toJson() => {
      if (difficulty != null) 'difficulty': difficulty,
      if (image != null) 'image': image,
    };
}
