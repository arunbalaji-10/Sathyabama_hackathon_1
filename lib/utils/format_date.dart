import 'package:intl/intl.dart';

String formatDateTime(DateTime dt) {
  final DateFormat formatter = DateFormat('dd MMM yyyy, hh:mm a');
  return formatter.format(dt);
}
