 
import '../models/user.dart';

abstract class ProfileRepository {
  Future<User> getProfile();
}

class FakeProfileRepository implements ProfileRepository {
  @override
  Future<User> getProfile() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const User(
      id: 'u1',
      name: 'Wahyu Boti',
      email: 'wahyu29@gmail.com',
    );
  }
}
