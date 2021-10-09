//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.florist_info.create_bouquet_plan.operation_output;

class FloristInfoCreateBouquetPlanOperationOutputPageStoreSortComparator {
  static Comparator getFlowersSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.colour == null && b.colour == null) {
            return 0;
          } else if (a.colour == null) {
            return 1;
          } else if (b.colour == null) {
            return -1;
          } else {
            return a.colour.compareTo(b.colour);
          }
        };
      } else {
        return (a, b) {
          if (a.colour == null && b.colour == null) {
            return 0;
          } else if (a.colour == null) {
            return -1;
          } else if (b.colour == null) {
            return 1;
          } else {
            return b.colour.compareTo(a.colour);
          }
        };
      }
    }
  }

  static Comparator getRosesSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.colour == null && b.colour == null) {
            return 0;
          } else if (a.colour == null) {
            return 1;
          } else if (b.colour == null) {
            return -1;
          } else {
            return a.colour.compareTo(b.colour);
          }
        };
      } else {
        return (a, b) {
          if (a.colour == null && b.colour == null) {
            return 0;
          } else if (a.colour == null) {
            return -1;
          } else if (b.colour == null) {
            return 1;
          } else {
            return b.colour.compareTo(a.colour);
          }
        };
      }
    }
  }
}
