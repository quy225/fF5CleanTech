class WaterStation {
  const WaterStation({
    required this.id,
    required this.name,
    required this.addressLine,
    required this.distanceKm,
    required this.free,
    required this.rating,
    required this.qualityLabel,
    this.open247 = true,
  });

  final String id;
  final String name;
  final String addressLine;
  final double distanceKm;
  final bool free;
  final double rating;
  final String qualityLabel;
  final bool open247;
}
