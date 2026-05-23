import 'dart:io'; void main() async { var file = File('assets/fruits/orange.png'); var bytes = await file.readAsBytes(); print(bytes.take(12).toList()); }
