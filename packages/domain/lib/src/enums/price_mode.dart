enum PriceMode {
  DAILY("daily","يوميًا","/day","/يوم"),
  WEEKLY("weekly","أسبوعي","/week","/أسبوع"),
  MONTHLY("monthly","شهريا","/month","/شهر");
  final String value;
  final String valueAr;
  final String per;
  final String perAr;
  const PriceMode(this.value, this.valueAr, this.per, this.perAr);


  static PriceMode fromValue(String value) {
    return PriceMode.values.firstWhere(
          (priceMode) => priceMode.value == value,
    );
  }
}
