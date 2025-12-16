import 'logic.dart';
import 'dart:io';

void main() {
  
  //test();
}

void test() {
  Person person = Person(Clothes.clothes, "steve");
  Bed bed = Bed();
  person.sleep(bed);
  person.sleep(bed);
  Person person2 = Person(null, "bob")..changeTo(Clothes.clothes)..changeTo(null);
  log("$person2 is in ${clFormat(person2.clothes)}.");
  Person person3 = Person(Clothes.clothes, "joe")..changeTo(Clothes.clothes)..changeTo(Clothes.pajamas)..sleep(bed);
  person.wakeup();
  person3.wakeup();
  if (logBuffer.toString() != File('log.txt').readAsStringSync()) {
    print("log doesn't match; expected log in log.txt; result in current_log.txt");
  }
  File("current_log.txt").writeAsStringSync(logBuffer.toString());
}