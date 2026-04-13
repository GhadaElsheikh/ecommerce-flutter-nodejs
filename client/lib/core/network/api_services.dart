import 'package:client/common/models/category_model.dart';
import 'package:client/common/models/order_model.dart';
import 'package:client/common/models/product_model.dart';
import 'package:client/features/auth/data/models/auth_response_model.dart';
import 'package:client/features/auth/data/models/login_request_model.dart';
import 'package:client/features/auth/data/models/sign_up_request_model.dart';
import 'package:client/features/cart/data/models/cart_model.dart';
import 'package:client/features/cart/data/models/cart_request_models.dart';
import 'package:client/features/wishlist/data/models/wishlist_response_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:client/core/network/dio_factory.dart';
import 'api_constants.dart';
part 'api_services.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  factory ApiService.create() => ApiService(DioFactory.getDio());

  @POST(ApiConstants.signUp)
  Future<AuthResponseModel> signUp(
    @Body() SignUpRequestModel body,
  );

  @POST(ApiConstants.login)
  Future<AuthResponseModel> login(
    @Body() LoginRequestModel body,
  );

  @GET(ApiConstants.categories)
  Future<List<CategoryModel>> getCategories();

  @GET(ApiConstants.products)
  Future<List<ProductModel>> getProducts({
    @Query('category') String? categoryId,
    @Query('search') String? search,
  });

  @GET(ApiConstants.orders)
  Future<List<OrderModel>> getOrders();

  @GET(ApiConstants.wishlist)
  Future<WishlistResponseModel> getWishlist();

  @POST(ApiConstants.wishlistItem)
  Future<void> addToWishlist(@Path('productId') String productId);

  @DELETE(ApiConstants.wishlistItem)
  Future<void> removeFromWishlist(@Path('productId') String productId);

  @GET(ApiConstants.cart)
  Future<CartModel> getCart();

  @POST(ApiConstants.cart)
  Future<CartModel> addToCart(@Body() AddToCartRequest body);

  @PUT(ApiConstants.cartItem)
  Future<CartModel> updateCartItem(
    @Path('itemId') String itemId,
    @Body() UpdateCartItemRequest body,
  );

  @DELETE(ApiConstants.cartItem)
  Future<CartModel> removeCartItem(@Path('itemId') String itemId);

  @DELETE(ApiConstants.cart)
  Future<void> clearCart();

  @POST(ApiConstants.orders)
  Future<OrderModel> placeOrder();
}
