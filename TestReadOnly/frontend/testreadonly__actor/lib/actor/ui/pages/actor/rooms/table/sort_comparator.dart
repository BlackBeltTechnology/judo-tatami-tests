//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.rooms.table;

class ActorRoomsTablePageStoreSortComparator {
  static Comparator getRoomsSortComparator(int columnIndex, bool asc) {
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
          if (a.area == null && b.area == null) {
            return 0;
          } else if (a.area == null) {
            return 1;
          } else if (b.area == null) {
            return -1;
          } else {
            return a.area.compareTo(b.area);
          }
        };
      } else {
        return (a, b) {
          if (a.area == null && b.area == null) {
            return 0;
          } else if (a.area == null) {
            return -1;
          } else if (b.area == null) {
            return 1;
          } else {
            return b.area.compareTo(a.area);
          }
        };
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) {
          if (a.built == null && b.built == null) {
            return 0;
          } else if (a.built == null) {
            return 1;
          } else if (b.built == null) {
            return -1;
          } else {
            return a.built.compareTo(b.built);
          }
        };
      } else {
        return (a, b) {
          if (a.built == null && b.built == null) {
            return 0;
          } else if (a.built == null) {
            return -1;
          } else if (b.built == null) {
            return 1;
          } else {
            return b.built.compareTo(a.built);
          }
        };
      }
    }
  }
}
