import '../models/user_model.dart';

// List users (dimulai dengan dummy users)
List<UserModel> userList = [
  UserModel(
    id: '1',
    username: 'admin',
    email: 'admin@keuangan.com',
    password: 'admin123',
    createdAt: DateTime(2025, 1, 1),
  ),
  UserModel(
    id: '2',
    username: 'user',
    email: 'user@keuangan.com',
    password: 'user123',
    createdAt: DateTime(2025, 1, 5),
  ),
];

// User yang sedang login
UserModel? currentUser;

// Fungsi login
bool login(String username, String password) {
  try {
    final user = userList.firstWhere(
      (u) => u.username == username && u.password == password,
    );
    currentUser = user;
    return true;
  } catch (e) {
    return false;
  }
}

// Fungsi registrasi / daftar akun baru
bool register(String username, String email, String password) {
  // Cek apakah username sudah ada
  try {
    userList.firstWhere((u) => u.username == username);
    return false; // Username sudah terdaftar
  } catch (e) {
    // Username tidak ada, lanjutkan registrasi
  }

  // Cek apakah email sudah ada
  try {
    userList.firstWhere((u) => u.email == email);
    return false; // Email sudah terdaftar
  } catch (e) {
    // Email tidak ada, lanjutkan registrasi
  }

  // Buat user baru
  final newUser = UserModel(
    id: '${userList.length + 1}',
    username: username,
    email: email,
    password: password,
    createdAt: DateTime.now(),
  );

  userList.add(newUser);
  return true;
}

// Fungsi logout
void logout() {
  currentUser = null;
}

// Cek apakah user sudah login
bool isLoggedIn() {
  return currentUser != null;
}
