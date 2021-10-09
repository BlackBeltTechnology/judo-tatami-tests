//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.garden_info.first_working_equipment.table;

class GardenInfoFirstWorkingEquipmentTablePageStoreSortComparator {
  static Comparator getFirstWorkingEquipmentSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) {
          if (a.name == null && b.name == null) {
            return 0;
          } else if (a.name == null) {
            return 1;
          } else if (b.name == null) {
            return -1;
          } else {
            return a.name.compareTo(b.name);
          }
        };
      } else {
        return (a, b) {
          if (a.name == null && b.name == null) {
            return 0;
          } else if (a.name == null) {
            return -1;
          } else if (b.name == null) {
            return 1;
          } else {
            return b.name.compareTo(a.name);
          }
        };
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.idNumber == null && b.idNumber == null) {
            return 0;
          } else if (a.idNumber == null) {
            return 1;
          } else if (b.idNumber == null) {
            return -1;
          } else {
            return a.idNumber.compareTo(b.idNumber);
          }
        };
      } else {
        return (a, b) {
          if (a.idNumber == null && b.idNumber == null) {
            return 0;
          } else if (a.idNumber == null) {
            return -1;
          } else if (b.idNumber == null) {
            return 1;
          } else {
            return b.idNumber.compareTo(a.idNumber);
          }
        };
      }
    }
  }
}
