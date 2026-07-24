class FilterOptionsModel {
  final String? specialtyId;
  final double minRating;
  final double maxPrice;
  final String? gender;
  final bool availableToday;

  FilterOptionsModel({
    this.specialtyId,
    this.minRating = 0.0,
    this.maxPrice = 1000.0,
    this.gender,
    this.availableToday = false,
  });

  FilterOptionsModel copyWith({
    String? specialtyId,
    double? minRating,
    double? maxPrice,
    String? gender,
    bool? availableToday,
  }) {
    return FilterOptionsModel(
      specialtyId: specialtyId ?? this.specialtyId,
      minRating: minRating ?? this.minRating,
      maxPrice: maxPrice ?? this.maxPrice,
      gender: gender ?? this.gender,
      availableToday: availableToday ?? this.availableToday,
    );
  }
}
