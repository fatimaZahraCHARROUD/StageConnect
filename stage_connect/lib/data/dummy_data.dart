import '../models/user.dart';

final List<User> dummyUsers = [
  User(
    id: 'u1',
    email: 'emailstd',
    password: '123456',
    nom: 'Fatima Zahra',
     adresse: 'Casablanca',
    type: UserType.student,
  ),
  User(
    id: 'e1',
    email: 'emailentr',
    password: '123456',
    nom: 'TechCorp',
    type: UserType.entreprise,
  ),
];
