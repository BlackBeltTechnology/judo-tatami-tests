part of testActor.rest;

abstract class RestSerializable {
  dynamic toJson();
  void fromJson(dynamic json);
}
