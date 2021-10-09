//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.gardener_info.create_garden.operation_input;

class GardenerInfoCreateGardenOperationInputPageStoreSortComparator {
  static Comparator getAllFlowersSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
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

  static Comparator getFlowersSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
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

  static Comparator getAnyGnomeSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) {
          if (a.hatColour == null && b.hatColour == null) {
            return 0;
          } else if (a.hatColour == null) {
            return 1;
          } else if (b.hatColour == null) {
            return -1;
          } else {
            return a.hatColour.compareTo(b.hatColour);
          }
        };
      } else {
        return (a, b) {
          if (a.hatColour == null && b.hatColour == null) {
            return 0;
          } else if (a.hatColour == null) {
            return -1;
          } else if (b.hatColour == null) {
            return 1;
          } else {
            return b.hatColour.compareTo(a.hatColour);
          }
        };
      }
    }
  }

  static Comparator getGnomeSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) {
          if (a.hatColour == null && b.hatColour == null) {
            return 0;
          } else if (a.hatColour == null) {
            return 1;
          } else if (b.hatColour == null) {
            return -1;
          } else {
            return a.hatColour.compareTo(b.hatColour);
          }
        };
      } else {
        return (a, b) {
          if (a.hatColour == null && b.hatColour == null) {
            return 0;
          } else if (a.hatColour == null) {
            return -1;
          } else if (b.hatColour == null) {
            return 1;
          } else {
            return b.hatColour.compareTo(a.hatColour);
          }
        };
      }
    }
  }
}
