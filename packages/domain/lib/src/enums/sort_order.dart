enum SortOrder {
  //ASCENDING("Ascending", "asc"),
 // DESCENDING("Descending", "desc"),
  RECENT("Recent","مؤخرًا", "recent"),
  PRICE_LOW_HIGH("Price Low High", "السعر منخفض مرتفع", "price_low_high"),
  PRICE_HIGH_LOW("Price High Low", "السعر مرتفع منخفض", "price_high_low");

  final String name;
  final String nameAr;
  final String value;

  const SortOrder(this.name,this.nameAr, this.value);

  static SortOrder fromName(String name) {
    return SortOrder.values.firstWhere(
      (sortOrder) => sortOrder.name == name,
    );
  }
  static SortOrder fromValue(String value) {
    return SortOrder.values.firstWhere(
          (sortOrder) => sortOrder.value == value,
    );
  }
}
