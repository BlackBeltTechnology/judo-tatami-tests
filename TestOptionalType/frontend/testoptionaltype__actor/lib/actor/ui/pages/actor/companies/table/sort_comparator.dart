//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.companies.table;

class ActorCompaniesTablePageStoreSortComparator {
  static Comparator getCompaniesSortComparator(int columnIndex, bool asc) {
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
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) {
          if (a.nameAndAddress == null && b.nameAndAddress == null) {
            return 0;
          } else if (a.nameAndAddress == null) {
            return 1;
          } else if (b.nameAndAddress == null) {
            return -1;
          } else {
            return a.nameAndAddress.compareTo(b.nameAndAddress);
          }
        };
      } else {
        return (a, b) {
          if (a.nameAndAddress == null && b.nameAndAddress == null) {
            return 0;
          } else if (a.nameAndAddress == null) {
            return -1;
          } else if (b.nameAndAddress == null) {
            return 1;
          } else {
            return b.nameAndAddress.compareTo(a.nameAndAddress);
          }
        };
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) {
          if (a.nameAndRegNumber == null && b.nameAndRegNumber == null) {
            return 0;
          } else if (a.nameAndRegNumber == null) {
            return 1;
          } else if (b.nameAndRegNumber == null) {
            return -1;
          } else {
            return a.nameAndRegNumber.compareTo(b.nameAndRegNumber);
          }
        };
      } else {
        return (a, b) {
          if (a.nameAndRegNumber == null && b.nameAndRegNumber == null) {
            return 0;
          } else if (a.nameAndRegNumber == null) {
            return -1;
          } else if (b.nameAndRegNumber == null) {
            return 1;
          } else {
            return b.nameAndRegNumber.compareTo(a.nameAndRegNumber);
          }
        };
      }
    }
  }
}
