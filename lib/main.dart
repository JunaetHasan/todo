import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app.dart';


void main () {
  runApp(Todo());
}

class Todoo {
  String title,description;
  bool isDone;
  Todoo(this.title,this.description,this.isDone);
}
