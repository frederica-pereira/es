class UserData {
  String uid;
  String email;
  String name;
  String account_type;

  UserData({
    required this.uid,
    required this.email,
    required this.name,
    required this.account_type,
  });

  String getUid() {
    return uid;
  }

  String getEmail() {
    return email;
  }

  String getName() {
    return name;
  }

  String getAccountType() {
    return account_type;
  }

}