class Profile {
  String _name = "", _email = "", _password = "", _type = "";
  int _sid = 0;
  Car? car;

  Profile(this._name, this._email, this._sid, this._password);

  getName() {
    return _name;
  }

  getEmail() {
    return _email;
  }

  getSid() {
    return _sid;
  }

  getPassword() {
    return _password;
  }

  getType() {
    return _type;
  }

  setName(String name) {
    _name = name;
  }

  setEmail(String email) {
    _email = email;
  }

  setSid(int sid) {
    _sid = sid;
  }

  setPassword(String password) {
    _password = password;
  }

  setType(String type) {
    _type = type;
  }
}

class Car {
  String plate = "", color = "", make = "", model = "";

  Car(this.plate, this.color, this.make, this.model);

  getPlate() {
    return plate;
  }

  getColor() {
    return color;
  }

  getMake() {
    return make;
  }

  getModel() {
    return model;
  }

  setPlate(String plate) {
    this.plate = plate;
  }

  setColor(String color) {
    this.color = color;
  }

  setMake(String make) {
    this.make = make;
  }

  setModel(String model) {
    this.model = model;
  }
}
