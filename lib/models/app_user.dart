class AppUser {
  const AppUser({
    required this.idBimbel,
    required this.email,
    required this.name,
    required this.password,
  });

  final String idBimbel;
  final String email;
  final String name;
  final String password;

  Map<String, dynamic> toMap() => {
    'idBimbel': idBimbel,
    'email': email,
    'name': name,
    'password': password,
  };

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      idBimbel: map['idBimbel'] as String,
      email: map['email'] as String,
      name: map['name'] as String,
      password: map['password'] as String,
    );
  }
}
