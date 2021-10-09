//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.doors.table;

class ActorDoorsTablePageStoreSortComparator {
  static Comparator getDoorsSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.sign == null && b.sign == null) {
            return 0;
          } else if (a.sign == null) {
            return 1;
          } else if (b.sign == null) {
            return -1;
          } else {
            return a.sign.compareTo(b.sign);
          }
        };
      } else {
        return (a, b) {
          if (a.sign == null && b.sign == null) {
            return 0;
          } else if (a.sign == null) {
            return -1;
          } else if (b.sign == null) {
            return 1;
          } else {
            return b.sign.compareTo(a.sign);
          }
        };
      }
    }
  }
}
