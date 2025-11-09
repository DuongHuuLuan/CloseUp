String getFullName(String? firstName, String? lastName) {
  String fullname = '${firstName ?? ''} ${lastName ?? ''}';
  return fullname.trim().isEmpty ? 'No Name' : fullname.trim();
}
