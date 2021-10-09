//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #storeFolderPath(#application.actor)+'enum_types.dart'
// Overwrite: true
// Template name: flutter/lib/store/enum_types.dart.hbs
// Application: TestReadOnly::Actor

part of actor.store;

T enumFromString<T>(List<T> values, String value) {
  return values.firstWhere((v) => v.toString().split('.')[1] == value, orElse: () => null);
}

enum TestReadOnlyMaterial {
  wood,
  plastic,
  fabric,
}
enum BooleanOperation {
  equals,
}
enum EnumerationOperation {
  equals,
  notEquals,
}
enum NumericOperation {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
}
enum StringOperation {
  lessThan,
  greaterThan,
  lessOrEqual,
  greaterOrEqual,
  equal,
  notEqual,
  matches,
  contain,
  beginWith,
}
