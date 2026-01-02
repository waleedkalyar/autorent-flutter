import 'package:autorent_place_picker/src/picker/app_auto_complete_search.dart';
import 'package:flutter/cupertino.dart';


class SearchBarController extends ChangeNotifier {
  late AppAutoCompleteSearchState _autoCompleteSearch;

  attach(AppAutoCompleteSearchState searchWidget) {
    _autoCompleteSearch = searchWidget;
  }

  /// Just clears text.
  clear() {
    _autoCompleteSearch.clearText();
  }

  /// Clear and remove focus (Dismiss keyboard)
  reset() {
    _autoCompleteSearch.resetSearchBar();
  }

  clearOverlay() {
    _autoCompleteSearch.clearOverlay();
  }
}