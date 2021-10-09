//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageSortComparatorPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/sort_comparator.dart.hbs
// Application: TestOptionalType::Actor
// Container: default

part of actor.ui.pages.actor.companies.create;

class ActorCompaniesCreatePageStoreSortComparator {
  static Comparator getBankAccountsSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.number == null && b.number == null) {
            return 0;
          } else if (a.number == null) {
            return 1;
          } else if (b.number == null) {
            return -1;
          } else {
            return a.number.compareTo(b.number);
          }
        };
      } else {
        return (a, b) {
          if (a.number == null && b.number == null) {
            return 0;
          } else if (a.number == null) {
            return -1;
          } else if (b.number == null) {
            return 1;
          } else {
            return b.number.compareTo(a.number);
          }
        };
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) {
          if (a.withdrawal == null && b.withdrawal == null) {
            return 0;
          } else if (a.withdrawal == null) {
            return 1;
          } else if (b.withdrawal == null) {
            return -1;
          } else {
            return a.withdrawal.compareTo(b.withdrawal);
          }
        };
      } else {
        return (a, b) {
          if (a.withdrawal == null && b.withdrawal == null) {
            return 0;
          } else if (a.withdrawal == null) {
            return -1;
          } else if (b.withdrawal == null) {
            return 1;
          } else {
            return b.withdrawal.compareTo(a.withdrawal);
          }
        };
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) {
          if (a.deposit == null && b.deposit == null) {
            return 0;
          } else if (a.deposit == null) {
            return 1;
          } else if (b.deposit == null) {
            return -1;
          } else {
            return a.deposit.compareTo(b.deposit);
          }
        };
      } else {
        return (a, b) {
          if (a.deposit == null && b.deposit == null) {
            return 0;
          } else if (a.deposit == null) {
            return -1;
          } else if (b.deposit == null) {
            return 1;
          } else {
            return b.deposit.compareTo(a.deposit);
          }
        };
      }
    }
    if (columnIndex == 4) {
      if (asc) {
        return (a, b) {
          if (a.balance == null && b.balance == null) {
            return 0;
          } else if (a.balance == null) {
            return 1;
          } else if (b.balance == null) {
            return -1;
          } else {
            return a.balance.compareTo(b.balance);
          }
        };
      } else {
        return (a, b) {
          if (a.balance == null && b.balance == null) {
            return 0;
          } else if (a.balance == null) {
            return -1;
          } else if (b.balance == null) {
            return 1;
          } else {
            return b.balance.compareTo(a.balance);
          }
        };
      }
    }
    if (columnIndex == 5) {
      if (asc) {
        return (a, b) {
          if (a.bankName == null && b.bankName == null) {
            return 0;
          } else if (a.bankName == null) {
            return 1;
          } else if (b.bankName == null) {
            return -1;
          } else {
            return a.bankName.compareTo(b.bankName);
          }
        };
      } else {
        return (a, b) {
          if (a.bankName == null && b.bankName == null) {
            return 0;
          } else if (a.bankName == null) {
            return -1;
          } else if (b.bankName == null) {
            return 1;
          } else {
            return b.bankName.compareTo(a.bankName);
          }
        };
      }
    }
  }

  static Comparator getMainAccountSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) {
          if (a.number == null && b.number == null) {
            return 0;
          } else if (a.number == null) {
            return 1;
          } else if (b.number == null) {
            return -1;
          } else {
            return a.number.compareTo(b.number);
          }
        };
      } else {
        return (a, b) {
          if (a.number == null && b.number == null) {
            return 0;
          } else if (a.number == null) {
            return -1;
          } else if (b.number == null) {
            return 1;
          } else {
            return b.number.compareTo(a.number);
          }
        };
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) {
          if (a.withdrawal == null && b.withdrawal == null) {
            return 0;
          } else if (a.withdrawal == null) {
            return 1;
          } else if (b.withdrawal == null) {
            return -1;
          } else {
            return a.withdrawal.compareTo(b.withdrawal);
          }
        };
      } else {
        return (a, b) {
          if (a.withdrawal == null && b.withdrawal == null) {
            return 0;
          } else if (a.withdrawal == null) {
            return -1;
          } else if (b.withdrawal == null) {
            return 1;
          } else {
            return b.withdrawal.compareTo(a.withdrawal);
          }
        };
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) {
          if (a.deposit == null && b.deposit == null) {
            return 0;
          } else if (a.deposit == null) {
            return 1;
          } else if (b.deposit == null) {
            return -1;
          } else {
            return a.deposit.compareTo(b.deposit);
          }
        };
      } else {
        return (a, b) {
          if (a.deposit == null && b.deposit == null) {
            return 0;
          } else if (a.deposit == null) {
            return -1;
          } else if (b.deposit == null) {
            return 1;
          } else {
            return b.deposit.compareTo(a.deposit);
          }
        };
      }
    }
    if (columnIndex == 4) {
      if (asc) {
        return (a, b) {
          if (a.balance == null && b.balance == null) {
            return 0;
          } else if (a.balance == null) {
            return 1;
          } else if (b.balance == null) {
            return -1;
          } else {
            return a.balance.compareTo(b.balance);
          }
        };
      } else {
        return (a, b) {
          if (a.balance == null && b.balance == null) {
            return 0;
          } else if (a.balance == null) {
            return -1;
          } else if (b.balance == null) {
            return 1;
          } else {
            return b.balance.compareTo(a.balance);
          }
        };
      }
    }
    if (columnIndex == 5) {
      if (asc) {
        return (a, b) {
          if (a.bankName == null && b.bankName == null) {
            return 0;
          } else if (a.bankName == null) {
            return 1;
          } else if (b.bankName == null) {
            return -1;
          } else {
            return a.bankName.compareTo(b.bankName);
          }
        };
      } else {
        return (a, b) {
          if (a.bankName == null && b.bankName == null) {
            return 0;
          } else if (a.bankName == null) {
            return -1;
          } else if (b.bankName == null) {
            return 1;
          } else {
            return b.bankName.compareTo(a.bankName);
          }
        };
      }
    }
  }
}
