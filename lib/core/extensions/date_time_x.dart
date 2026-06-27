/// Parse a UTC timestamp string to a local [DateTime].
///
/// Supabase returns ISO-8601 timestamps that may or may not end in 'Z'.
/// This helper ensures consistent local-time conversion.
DateTime parseUtcTimestamp(String value) {
  final dt = DateTime.parse(value);
  if (dt.isUtc) return dt.toLocal();
  return DateTime.utc(
    dt.year,
    dt.month,
    dt.day,
    dt.hour,
    dt.minute,
    dt.second,
    dt.millisecond,
    dt.microsecond,
  ).toLocal();
}
