bool is_valid_time_range(DateTime start, DateTime end) {
  if (end.isAfter(start)) {
    return (true);
  }
  return (false);
}

bool is_overlapping(
  DateTime start1,
  DateTime end1,
  DateTime start2,
  DateTime end2,
) {
  if (!is_valid_time_range(start1, end1)) {
    return (false);
  }
  if (!is_valid_time_range(start2, end2)) {
    return (false);
  }
  if (start2.isAfter(end1)) {
    return (false);
  }
  if (start1.isAfter(end2)) {
    return (false);
  }
  if (end1.isAtSameMomentAs(start2) || end2.isAtSameMomentAs(start1)) {
    return (false);
  }
  return (true);
}

int calculate_duration(DateTime start, DateTime end) {
  int duration;
  int hour;

  duration = end.minute - start.minute;
  if (!is_valid_time_range(start, end)) {
    return (-1);
  }
  if (duration < 0) {
    return (-1);
  }
  if (duration >= 0) {
    if (start.hour < end.hour) {
      hour = end.hour - start.hour;
      return (hour * 60);
    }
    return (-1);
  }
  return (-1);
}
