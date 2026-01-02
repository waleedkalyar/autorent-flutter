import 'dart:convert';
import 'dart:io';
import 'package:autorent/generated/assets.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:csv/csv.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

Future<void> convertArbToCsv() async {
  // 1. Load ARB file from assets
 try { final String arbContent = await rootBundle.loadString("Assets.l10nAppEn");
  final Map<String, dynamic> arbMap = json.decode(arbContent);

  // 2. Create CSV data
  List<List<String>> csvData = [
    ['English Version', 'Arabic Version'],
    ...arbMap.values.map((value) => [value.toString(), '']),
  ];
  final csvString = const ListToCsvConverter().convert(csvData);

  // 3. Get iOS documents directory
  final dir = await getApplicationDocumentsDirectory();
  final filePath = '${dir.path}/translations.csv';
  final file = File(filePath);

  // 4. Save CSV
  await file.writeAsString(csvString);
  print('CSV saved at: $filePath');

  // 5. Share CSV file
  await Share.shareXFiles([XFile(file.path)], text: 'ARB to CSV translation file');

} catch (e) {
print('Error: $e');
}
}
