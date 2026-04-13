class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'http://192.168.1.9:3000/api/v1';

  static const String signUp = '/auth/register';
  static const String login = '/auth/login';
  static const String refreshToken = '/auth/refresh';

  static const String categories = '/categories';

  static const String products = '/products';

  static const String orders = '/orders';

  static const String wishlist = '/wishlist';
  static const String wishlistItem = '/wishlist/{productId}';

  static const cart = '/cart';
  static const cartItem = '/cart/{itemId}';
}
