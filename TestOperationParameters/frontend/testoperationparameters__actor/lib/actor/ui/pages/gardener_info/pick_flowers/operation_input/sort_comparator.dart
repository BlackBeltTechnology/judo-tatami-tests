//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestOperationParameters::Actor
// Container: default

part of actor.ui.pages.gardener_info.pick_flowers.operation_input;

class GardenerInfoPickFlowersOperationInputPageStoreSortComparator {
  static Comparator getDaisiesSortComparator(int columnIndex, bool asc) {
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

  static Comparator getDelicateFlowersSortComparator(int columnIndex, bool asc) {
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

  static Comparator getRedFlowersSortComparator(int columnIndex, bool asc) {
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

  static Comparator getWorkingEquipmentSortComparator(int columnIndex, bool asc) {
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

  static Comparator getLawnSortComparator(int columnIndex, bool asc) {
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
  }

  static Comparator getWelcomeFlowerSortComparator(int columnIndex, bool asc) {}
}
