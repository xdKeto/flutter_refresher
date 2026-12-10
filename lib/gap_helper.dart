import 'package:material_ui/material_ui.dart';

extension GapHelper on num {
  SizedBox get height => SizedBox(height: toDouble());
  SizedBox get width => SizedBox(width: toDouble());
}
