part of employee.rest;

abstract class RestSerializable {
  dynamic toJson();
  void fromJson(dynamic json);
}
