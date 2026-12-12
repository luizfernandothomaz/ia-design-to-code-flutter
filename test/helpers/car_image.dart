import 'dart:io';

import 'package:flutter/widgets.dart';

/// Foto de carro mock (recorte da Home web, 2x) para testes e goldens.
Widget carImage({double height = 70}) => Image.memory(
  File('test/fixtures/car_nissan_gtr.png').readAsBytesSync(),
  height: height,
  fit: BoxFit.contain,
);
