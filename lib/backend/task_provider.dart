import "package:flutter/material.dart";
import "package:velocity_x/velocity_x.dart";

class TaskProvider with ChangeNotifier {
  // All Data holders : -- 7 to 12 --
  final List<Map<String, String>> _tasksList = [];
  final List<Map<String, String>> _completeTasks = [];
  final List<Map<String, String>> _searchTasksList = [];
  final List<Map<String, String>> _searchCompleteList = [];
  bool _isSearch = false;
  String searchData = "";
  String theme = "light";
  ThemeMode themedata = ThemeMode.light;

  // Getters for accessing custom Data : -- 15 to 31 --
  List<Map> get tasksList {
    if (searchData.isEmptyOrNull) {
      return _tasksList;
    } else {
      return _searchTasksList;
    }
  }

  List<Map> get completeTasks {
    if (searchData.isEmptyOrNull) {
      return _completeTasks;
    } else {
      return _searchCompleteList;
    }
  }

  bool get isSearch => _isSearch;

  // All Functions to manage Data :

  void addTask(String task) {
    _tasksList.insert(0, {"task": task, "check": "false"});
    notifyListeners();
  }

  void updateTask(int index, String newTask) {
    _tasksList[index]["task"] = newTask;
    notifyListeners();
  }

  void removeTask(int index) {
    _tasksList.removeAt(index);
    notifyListeners();
  }

  void addCompleteTask(int index) {
    var removedTask = _tasksList.removeAt(index);
    _completeTasks.insert(0, removedTask);
    notifyListeners();
  }

  void removeCompleteTask(int index) {
    _completeTasks.removeAt(index);
    notifyListeners();
  }

  void changeBoolOfList(bool newValue, int index) {
    _tasksList[index]["check"] = newValue.toString();
    notifyListeners();
  }

  void changeSearchBool(bool newValue) {
    _isSearch = newValue;
    notifyListeners();
  }

  bool convertStringtoBool(String answer) {
    if (answer == "true") {
      return true;
    } else {
      return false;
    }
  }

  void addToSearchTasksList(String value) {
    _searchTasksList.clear();
    for (Map<String, String> x in _tasksList) {
      if (x["task"]!.toLowerCase().startsWith(value.toLowerCase())) {
        _searchTasksList.insert(0, x);
      }
    }
    notifyListeners();
  }

  void addToSearchCompleteList(String value) {
    _searchCompleteList.clear();
    for (Map<String, String> x in _completeTasks) {
      if (x["task"]!.toLowerCase().startsWith(value.toLowerCase())) {
        _searchCompleteList.insert(0, x);
      }
    }
    notifyListeners();
  }

  void changeTheme(ThemeMode value, String themeName) {
    theme = themeName;
    themedata = value;
    notifyListeners();
  }

  void notifyToAll() {
    notifyListeners();
  }
}
