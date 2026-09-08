class ArtisanProfile {
  final String id;
  final String name;
  final String aadhaarHash;
  final bool isVerified;
  final String craftType;
  final String location;
  final List<String> eligibleGovtSchemes;

  ArtisanProfile({
    required this.id,
    required this.name,
    required this.aadhaarHash,
    this.isVerified = false,
    this.craftType = '',
    this.location = '',
    this.eligibleGovtSchemes = const [],
  });
}
