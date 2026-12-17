class Company {
  final String ticker;
  final String name;
  final String sector;
  final double price;
  final String currency;
  final int score;
  final String summary;
  final List<String> strengths;
  final List<String> watchPoints;

  Company({
    required this.ticker,
    required this.name,
    required this.sector,
    required this.price,
    required this.currency,
    required this.score,
    required this.summary,
    required this.strengths,
    required this.watchPoints,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      ticker: json['ticker'] as String,
      name: json['name'] as String,
      sector: (json['sector'] ?? '') as String,
      price: (json['price'] as num).toDouble(),
      currency: (json['currency'] ?? '') as String,
      score: json['score'] as int,
      summary: (json['summary'] ?? '') as String,
      strengths: List<String>.from(json['strengths'] ?? []),
      watchPoints: List<String>.from(json['watchPoints'] ?? []),
    );
  }
}
