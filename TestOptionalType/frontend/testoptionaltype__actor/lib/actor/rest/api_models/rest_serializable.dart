part of actor.rest;

abstract class RestSerializable {
  dynamic toJson();
  void fromJson(dynamic json);
}
