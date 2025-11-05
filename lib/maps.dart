void main()
{
  var map={"rollno":101,"name":"Ram","marks":56};
  print(map);
  print(map.length);// length of the string
  print(map["rollno"]);//for finding specific value
  print(map.isNotEmpty);
  print(map.isEmpty);
  print(map.keys);
  print(map.values);
  print(map.hashCode);
  map.remove("rollno");
  map.clear();
  print(map.containsKey("rollno"));
  map.toString();
  print(map.containsValue(101));
  print(map);
}