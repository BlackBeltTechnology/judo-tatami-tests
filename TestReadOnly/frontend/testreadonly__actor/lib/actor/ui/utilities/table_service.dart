part of judo.ui.pages.utility;

class SortSettings {
  final int sortColumnIndex;
  final String sortColumnName;
  final bool sortAsc;

  const SortSettings(this.sortColumnIndex, this.sortColumnName, this.sortAsc);
}

@lazySingleton
class TableService {
  Map<String, SortSettings> stored = {};

  SortSettings loadSortingUsingFallback(String key, {int sortColumnIndex, String sortColumnName, bool sortAsc}) {
    stored.putIfAbsent(key, () {
      return SortSettings(sortColumnIndex, sortColumnName, sortAsc);
    });
    return stored[key];
  }

  void storeSorting(String key, {int sortColumnIndex, String sortColumnName, bool sortAsc}) {
    stored[key] = SortSettings(sortColumnIndex, sortColumnName, sortAsc);
  }
}
