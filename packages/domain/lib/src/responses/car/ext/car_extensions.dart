import '../../../../lib.dart';
import '../../../utils/extensions.dart';

extension CarExtensions on CarResponse {
  String? getPriceFromMode(PriceMode mode) {
    switch (mode) {
      case PriceMode.DAILY:
        return dailysale != null
            ? dailysale?.toSafeIntPriceDisplay(daily)
            : daily.toSafeIntPriceDisplayOnly();
      case PriceMode.WEEKLY:
        return weeklysale != null
            ? weeklysale?.toSafeIntPriceDisplay(weekly)
            : weekly.toSafeIntPriceDisplayOnly();
      case PriceMode.MONTHLY:
        return monthlysale != null
            ? monthlysale?.toSafeIntPriceDisplay(monthly)
            : monthly.toSafeIntPriceDisplayOnly();
    }
  }

  String? getNoDiscountPriceFromMode(PriceMode mode) {
    switch (mode) {
      case PriceMode.DAILY:
        return dailysale != null ? daily?.toSafeIntPriceDisplayOnly() : "";
      case PriceMode.WEEKLY:
        return weeklysale != null ? weekly?.toSafeIntPriceDisplayOnly() : "";
      case PriceMode.MONTHLY:
        return monthlysale != null ? monthly?.toSafeIntPriceDisplayOnly() : "";
    }
  }

  String? getPercentageDiscount(PriceMode mode) {
    if (mode == PriceMode.DAILY) {
      return "${(100 - ((double.tryParse(dailysale ?? "0")! / double.tryParse(daily ?? "1")!) * 100).toInt()).toString()}% Off";
    } else if (mode == PriceMode.WEEKLY) {
      return "${(100 - ((double.tryParse(weeklysale ?? "0")! / double.tryParse(weekly ?? "1")!) * 100)).toInt().toString()}% Off";
    } else {
      return "${(100 - ((double.tryParse(monthlysale ?? "0")! / double.tryParse(monthly ?? "1")!) * 100)).toInt().toString()}% Off";
    }
  }
}

extension CarDetailExtensions on CarDetail {
  String? getPriceFromMode(PriceMode mode) {
    switch (mode) {
      case PriceMode.DAILY:
        return dailysale != null
            ? dailysale?.toSafeIntPriceDisplay(daily)
            : daily.toSafeIntPriceDisplayOnly();
      case PriceMode.WEEKLY:
        return weeklysale != null
            ? weeklysale?.toSafeIntPriceDisplay(weekly)
            : weekly.toSafeIntPriceDisplayOnly();
      case PriceMode.MONTHLY:
        return monthlysale != null
            ? monthlysale?.toSafeIntPriceDisplay(monthly)
            : monthly.toSafeIntPriceDisplayOnly();
    }
  }

  String? getNoDiscountPriceFromMode(PriceMode mode) {
    switch (mode) {
      case PriceMode.DAILY:
        return dailysale != null ? daily?.toSafeIntPriceDisplayOnly() : "";
      case PriceMode.WEEKLY:
        return weeklysale != null ? weekly?.toSafeIntPriceDisplayOnly() : "";
      case PriceMode.MONTHLY:
        return monthlysale != null ? monthly?.toSafeIntPriceDisplayOnly() : "";
    }
  }

  String? getPercentageDiscount(PriceMode mode) {
    if (mode == PriceMode.DAILY) {
      return "${(100 - ((double.tryParse(dailysale ?? "0")! / double.tryParse(daily ?? "1")!) * 100).toInt()).toString()}% Off";
    } else if (mode == PriceMode.WEEKLY) {
      return "${(100 - ((double.tryParse(weeklysale ?? "0")! / double.tryParse(weekly ?? "1")!) * 100)).toInt().toString()}% Off";
    } else {
      return "${(100 - ((double.tryParse(monthlysale ?? "0")! / double.tryParse(monthly ?? "1")!) * 100)).toInt().toString()}% Off";
    }
  }
}

extension CarAdditionalService on RentalAdditional {
  String getPriceFromMode(PriceMode mode) {
    if (type != "multiple") {
      return daily.toSafeIntPriceDisplayOnly();
    } else {
      switch (mode) {
        case PriceMode.DAILY:
          return daily.toSafeIntPriceDisplayOnly();
        case PriceMode.WEEKLY:
          return weekly.toSafeIntPriceDisplayOnly();
        case PriceMode.MONTHLY:
          return monthly.toSafeIntPriceDisplayOnly();
      }
    }
  }


  String getPriceFromDuration(int duration) {
    if (type != "multiple") {
      return daily.toSafeIntPriceDisplayOnly();
    } else {
      if (duration < 7) {
        double perDayPrice = double.tryParse(daily ?? "0.0") ?? 0.0;
        return (perDayPrice * duration).toStringAsFixed(2);
      } else if (duration >= 7 && duration < 30) {
        double unitPrice = double.tryParse(weekly ?? "0.0") ?? 0.0;
        double perDayPrice = unitPrice / 7;
        return (perDayPrice * duration).toStringAsFixed(2);
      } else if (duration >= 30) {
        double unitPrice = double.tryParse(monthly ?? "0.0") ?? 0.0;
        double perDayPrice = unitPrice / 30;
        return (perDayPrice * duration).toStringAsFixed(2);
      } else {
        return daily.toSafeIntPriceDisplayOnly();
      }
    }
  }
}

extension OrderAdditionalService on AdditionalCharges {
  // String getPriceFromMode(PriceMode mode) {
  //   if (type != "multiple") {
  //     return daily.toSafeIntPriceDisplayOnly();
  //   } else {
  //     switch (mode) {
  //       case PriceMode.DAILY:
  //         return daily.toSafeIntPriceDisplayOnly();
  //       case PriceMode.WEEKLY:
  //         return weekly.toSafeIntPriceDisplayOnly();
  //       case PriceMode.MONTHLY:
  //         return monthly.toSafeIntPriceDisplayOnly();
  //     }
  //   }
  // }

}

