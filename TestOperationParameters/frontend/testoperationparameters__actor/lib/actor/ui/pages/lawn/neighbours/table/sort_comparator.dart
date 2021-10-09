//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.lawn.neighbours.table;

class LawnNeighboursTablePageStoreSortComparator {
  static Comparator getNeighboursSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) {
          if (a.address == null && b.address == null) {
            return 0;
          } else if (a.address == null) {
            return 1;
          } else if (b.address == null) {
            return -1;
          } else {
            return a.address.compareTo(b.address);
          }
        };
      } else {
        return (a, b) {
          if (a.address == null && b.address == null) {
            return 0;
          } else if (a.address == null) {
            return -1;
          } else if (b.address == null) {
            return 1;
          } else {
            return b.address.compareTo(a.address);
          }
        };
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.id == null && b.id == null) {
            return 0;
          } else if (a.id == null) {
            return 1;
          } else if (b.id == null) {
            return -1;
          } else {
            return a.id.compareTo(b.id);
          }
        };
      } else {
        return (a, b) {
          if (a.id == null && b.id == null) {
            return 0;
          } else if (a.id == null) {
            return -1;
          } else if (b.id == null) {
            return 1;
          } else {
            return b.id.compareTo(a.id);
          }
        };
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) {
          if (a.lastMowingDate == null && b.lastMowingDate == null) {
            return 0;
          } else if (a.lastMowingDate == null) {
            return 1;
          } else if (b.lastMowingDate == null) {
            return -1;
          } else {
            return a.lastMowingDate.compareTo(b.lastMowingDate);
          }
        };
      } else {
        return (a, b) {
          if (a.lastMowingDate == null && b.lastMowingDate == null) {
            return 0;
          } else if (a.lastMowingDate == null) {
            return -1;
          } else if (b.lastMowingDate == null) {
            return 1;
          } else {
            return b.lastMowingDate.compareTo(a.lastMowingDate);
          }
        };
      }
    }
  }
}
