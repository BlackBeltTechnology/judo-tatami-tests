//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestTransientFields::Actor
// Container: default

part of actor.ui.pages.campaign.calculate_message.operation_output;

class CampaignCalculateMessageOperationOutputPageStoreSortComparator {
  static Comparator getAllManagersSortComparator(int columnIndex, bool asc) {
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
          if (a.email == null && b.email == null) {
            return 0;
          } else if (a.email == null) {
            return 1;
          } else if (b.email == null) {
            return -1;
          } else {
            return a.email.compareTo(b.email);
          }
        };
      } else {
        return (a, b) {
          if (a.email == null && b.email == null) {
            return 0;
          } else if (a.email == null) {
            return -1;
          } else if (b.email == null) {
            return 1;
          } else {
            return b.email.compareTo(a.email);
          }
        };
      }
    }
  }

  static Comparator getAssistantsSortComparator(int columnIndex, bool asc) {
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
          if (a.email == null && b.email == null) {
            return 0;
          } else if (a.email == null) {
            return 1;
          } else if (b.email == null) {
            return -1;
          } else {
            return a.email.compareTo(b.email);
          }
        };
      } else {
        return (a, b) {
          if (a.email == null && b.email == null) {
            return 0;
          } else if (a.email == null) {
            return -1;
          } else if (b.email == null) {
            return 1;
          } else {
            return b.email.compareTo(a.email);
          }
        };
      }
    }
  }

  static Comparator getManagerSortComparator(int columnIndex, bool asc) {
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
          if (a.email == null && b.email == null) {
            return 0;
          } else if (a.email == null) {
            return 1;
          } else if (b.email == null) {
            return -1;
          } else {
            return a.email.compareTo(b.email);
          }
        };
      } else {
        return (a, b) {
          if (a.email == null && b.email == null) {
            return 0;
          } else if (a.email == null) {
            return -1;
          } else if (b.email == null) {
            return 1;
          } else {
            return b.email.compareTo(a.email);
          }
        };
      }
    }
  }
}
