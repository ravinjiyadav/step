class DropdownModel {
  String _name = '';
  String _value = '';

  DropdownModel();

  DropdownModel.fromMap(String name, String value) {
    _name = name;
    _value = value;
  }

  String get name => _name;
  String get value => _value;
}
