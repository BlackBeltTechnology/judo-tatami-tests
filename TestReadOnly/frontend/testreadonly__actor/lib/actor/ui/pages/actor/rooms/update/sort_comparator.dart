//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestReadOnly::Actor
// Container: default

part of actor.ui.pages.actor.rooms.update;

class ActorRoomsUpdatePageStoreSortComparator {
  static Comparator getColoursSortComparator(int columnIndex, bool asc) {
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
          if (a.red == null && b.red == null) {
            return 0;
          } else if (a.red == null) {
            return 1;
          } else if (b.red == null) {
            return -1;
          } else {
            return a.red.compareTo(b.red);
          }
        };
      } else {
        return (a, b) {
          if (a.red == null && b.red == null) {
            return 0;
          } else if (a.red == null) {
            return -1;
          } else if (b.red == null) {
            return 1;
          } else {
            return b.red.compareTo(a.red);
          }
        };
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) {
          if (a.green == null && b.green == null) {
            return 0;
          } else if (a.green == null) {
            return 1;
          } else if (b.green == null) {
            return -1;
          } else {
            return a.green.compareTo(b.green);
          }
        };
      } else {
        return (a, b) {
          if (a.green == null && b.green == null) {
            return 0;
          } else if (a.green == null) {
            return -1;
          } else if (b.green == null) {
            return 1;
          } else {
            return b.green.compareTo(a.green);
          }
        };
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) {
          if (a.blue == null && b.blue == null) {
            return 0;
          } else if (a.blue == null) {
            return 1;
          } else if (b.blue == null) {
            return -1;
          } else {
            return a.blue.compareTo(b.blue);
          }
        };
      } else {
        return (a, b) {
          if (a.blue == null && b.blue == null) {
            return 0;
          } else if (a.blue == null) {
            return -1;
          } else if (b.blue == null) {
            return 1;
          } else {
            return b.blue.compareTo(a.blue);
          }
        };
      }
    }
  }

  static Comparator getFurnituresSortComparator(int columnIndex, bool asc) {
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
          if (a.price == null && b.price == null) {
            return 0;
          } else if (a.price == null) {
            return 1;
          } else if (b.price == null) {
            return -1;
          } else {
            return a.price.compareTo(b.price);
          }
        };
      } else {
        return (a, b) {
          if (a.price == null && b.price == null) {
            return 0;
          } else if (a.price == null) {
            return -1;
          } else if (b.price == null) {
            return 1;
          } else {
            return b.price.compareTo(a.price);
          }
        };
      }
    }
  }

  static Comparator getFrontDoorSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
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

  static Comparator getBackDoorSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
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
