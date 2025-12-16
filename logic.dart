StringBuffer logBuffer = StringBuffer();

void log(Object string) {
  print(string);
  logBuffer.writeln(string);
}

class Person {
  Person(this._clothes, this.name) {
    if(clothes == null) {
      print("ERR: $this has invalid clothes: ${clFormat(clothes)}.");
    }
    log("new person $this");
  }

  final String name;

  Bed get bed => _bed;
  Bed _bed;
  bool get asleep => bed != null;
  
  Clothes _clothes;
  Clothes get clothes => _clothes;

  void changeTo(Clothes c) {
    if(c == null) {
      print("ERR: $this tried to wear invalid clothes: ${clFormat(c)}.");
      return;
    }
    if(!asleep) {
      if(c == clothes) {
        log("ERR: $this already in ${clFormat(c)}.");
      } else {
        _clothes = c;
        log("$this changed, now in ${clFormat(c)}.");
      }
    } else {
      log("ERR: $this (asleep) tried to change.");
    }
  }

  void sleep(Bed bed) {
    if (!asleep) {
      if(clothes != Clothes.pajamas) {
        log("warning: $this is sleeping in ${clFormat(clothes)}.");
      }
      bed._sleep(this);
      _bed = bed;
    } else {
      log("ERR: $this tried to sleep while already asleep.");
    }
  }

  void wakeup() {
    if (asleep) {
      bed._wakeup();
      _bed = null;
    } else {
      log("ERR: $this tried to wake up while already woken up.");
    }
  }  

  String toString() => "$name";
}

enum Clothes {
  clothes,
  pajamas,
}

String clFormat(Clothes c) {
  switch(c) {
    case Clothes.clothes:
      return "clothes";
    case Clothes.pajamas:
      return "pajamas";
    case null:
      return "<NULL>";
    default: 
      log("ERR_INTERNAL: clFormat does not recognize $c.");
      return "<CL-ERR>";
  }
}

class Bed {
  Person _person;
  Person get person => _person;

  void _sleep(Person newPerson) {
    if (person != null) {
      log("$newPerson wakes up $person.");
      person.wakeup();
    }

      _person = newPerson;
      log("$person gets into bed and falls asleep.");
  }

  void _wakeup() {
    if (person != null) {
    log("$person gets out of bed.");
    _person = null;
    }
  }
}