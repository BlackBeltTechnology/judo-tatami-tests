import 'package:test_operation_parameters/actor/ui/utilities/package.dart';

/// Userland Config for Tables, feel free to override or extend to specialize!
class TableConfig {
  bool rowClickNavigate;
  List<FilterStore> defaultOpenedFilters;
  List<FilterStore> selectableFilters;
  bool sortAsc; // not used yet
  int sortColumnIndex; // not used yet
  String sortColumnName; // not used yet
  bool filtersHorizontalOrientation;
  int numberOfColumnsAfterFilterHorizontalInDialog;

  TableConfig({
    this.rowClickNavigate = true,
    this.defaultOpenedFilters = const [],
    this.selectableFilters = const [],
    this.sortAsc = false,
    this.sortColumnIndex = 0,
    this.sortColumnName = '',
    this.filtersHorizontalOrientation = true,
    this.numberOfColumnsAfterFilterHorizontalInDialog = 4,
  });
}
