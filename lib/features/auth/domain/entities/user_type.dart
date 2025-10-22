enum UserType {
  admin,
  restaurantOwner,
  restaurantManager,
  staff,
  guest
}

extension UserTypeExtension on UserType {
  String get value {
    switch (this) {
      case UserType.admin:
        return 'admin';
      case UserType.restaurantOwner:
        return 'restaurant_owner';
      case UserType.restaurantManager:
        return 'restaurant_manager';
      case UserType.staff:
        return 'staff';
      case UserType.guest:
        return 'guest';
    }
  }

  static UserType fromString(String value) {
    switch (value) {
      case 'admin':
        return UserType.admin;
      case 'restaurant_owner':
        return UserType.restaurantOwner;
      case 'restaurant_manager':
        return UserType.restaurantManager;
      case 'staff':
        return UserType.staff;
      case 'guest':
        return UserType.guest;
      default:
        throw Exception('Invalid user type: $value');
    }
  }
} 