import 'package:flutter/material.dart';
import '/core/repositories/AppRepository.dart';
import '/screens/categories_screen.dart';
import '/screens/profile/profile_screen.dart';
import '/screens/search_screen.dart';
import '/shared_components/loading_screen.dart';
import '../models/article.dart';
import '../models/screen_params/RegisterParams.dart';
import '../models/screen_params/SearchPayloadParam.dart';
import '../screens/cart/cart_screen.dart';
import '../screens/details/details_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/profile/account_deletion_screen.dart';
import '../screens/profile/confidentiality_screen.dart';
import '../screens/profile/my_address_screen.dart';
import '../screens/profile/my_orders_screen.dart';
import '../screens/profile/profile_edition_screen.dart';
import '../screens/profile/warning_screen.dart';
import '../screens/security/edit_password.dart';
import '../screens/security/login_screen.dart';

import '../screens/order_process/Add_address_screen.dart';
import '../screens/order_process/add_card_screen.dart';
import '../screens/article_signal_signal_screen.dart';
import '../screens/order_process/checkout_screen.dart';
import '../screens/code_verify_screen.dart';
import '../screens/security/register_screen.dart';
import '../screens/security/reset_password_screen.dart';
import '../screens/order_process/shopping_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/order_process/status_payment.dart';

// Onboarding screens
import '../screens/onboarding/WelcomeScreen.dart';
import '../screens/onboarding/PhoneVerificationScreen.dart';
import '../screens/onboarding/PinVerificationScreen.dart';
import '../screens/onboarding/BusinessSectorScreen.dart';
import '../screens/onboarding/BusinessTypeScreen.dart';
import '../screens/onboarding/ShopLogoQuestionScreen.dart';
import '../screens/onboarding/ShopLogoUploadScreen.dart';
import '../screens/onboarding/ShopNameDescriptionScreen.dart';
import '../screens/onboarding/ShopLocationScreen.dart';
import '../screens/onboarding/ShopPhoneScreen.dart';
import '../screens/onboarding/ProductImageQuestionScreen.dart';
import '../screens/onboarding/ProductImageUploadScreen.dart';
import '../screens/onboarding/ProductNameScreen.dart';
import '../screens/onboarding/ProductDescriptionScreen.dart';
import '../screens/onboarding/ProductPriceScreen.dart';
import '../screens/onboarding/ProductCategoriesScreen.dart';
import '../screens/onboarding/AddMoreProductsScreen.dart';
import '../screens/onboarding/AppPreviewScreen.dart';
import '../screens/onboarding/PricingScreen.dart';
import '../screens/onboarding/DevelopmentPlanScreen.dart';
import '../screens/onboarding/DataPreviewScreen.dart';
import '../screens/onboarding/PaymentScreen.dart';
import '../screens/onboarding/PaymentConfirmationScreen.dart';

class RouterGenerator {
  static const splashRoute = "/";
  static const introRoute = "/intro";
  static const homeRoute = "/home";
  static const detailsRoute = "/details";
  static const cartRoute = "/cart";
  static const profileRoute = "/profile";
  static const profileEditionRoute = "/profileEdition";
  static const myOrdersRoute = "/myOrders";
  static const myAdressRoute = "/myAddress";
  static const loginRoute = "/login";
  static const registerRoute = "/register";
  static const shoppingRoute = "/shopping";
  static const categoriesRoute = "/categories";
  static const searchProductRoute = "/searchProduct";
  static const notificationsRoute = "/notifications";
  static const resetpasswordRoute = "/resetpassword";
  static const editpasswordRoute = "/editpassword";
  static const checkoutRoute = "/checkout";
  static const addcardRoute = "/addcard";
  static const addadressRoute = "/addadress";
  static const statuspaymentRoute = "/statuspayment";
  static const codeverifyRoute = "/codeverify";
  static const articlesignalRoute = "/articlesignal";
  static const accountDeletionRoute = "/accountdeletion";
  static const confidentialityRoute = "/confidentiality";
  static const warningRoute = "/warning";

  // Onboarding routes
  static const onboardingWelcomeRoute = "/onboarding/welcome";
  static const onboardingPhoneVerificationRoute = "/onboarding/phone-verification";
  static const onboardingPinVerificationRoute = "/onboarding/pin-verification";
  static const onboardingBusinessSectorRoute = "/onboarding/business-sector";
  static const onboardingBusinessTypeRoute = "/onboarding/business-type";
  static const onboardingShopLogoQuestionRoute = "/onboarding/shop-logo-question";
  static const onboardingShopLogoUploadRoute = "/onboarding/shop-logo-upload";
  static const onboardingShopNameDescriptionRoute = "/onboarding/shop-name-description";
  static const onboardingShopLocationRoute = "/onboarding/shop-location";
  static const onboardingShopPhoneRoute = "/onboarding/shop-phone";
  static const onboardingProductImageQuestionRoute = "/onboarding/product-image-question";
  static const onboardingProductImageUploadRoute = "/onboarding/product-image-upload";
  static const onboardingProductNameRoute = "/onboarding/product-name";
  static const onboardingProductDescriptionRoute = "/onboarding/product-description";
  static const onboardingProductPriceRoute = "/onboarding/product-price";
  static const onboardingProductCategoriesRoute = "/onboarding/product-categories";
  static const onboardingAddMoreProductsRoute = "/onboarding/add-more-products";
  static const onboardingAppPreviewRoute = "/onboarding/app-preview";
  static const onboardingPricingRoute = "/onboarding/pricing";
  static const onboardingDevelopmentPlanRoute = "/onboarding/development-plan";
  static const onboardingDataPreviewRoute = "/onboarding/data-preview";
  static const onboardingPaymentRoute = "/onboarding/payment";
  static const onboardingPaymentConfirmationRoute = "/onboarding/payment-confirmation";

  static Route<dynamic> navigate(RouteSettings setting) {
    debugPrint("RouteSettings $setting");

    bool isSecure = false;

    Widget page = LoadingScreen();

    switch (setting.name) {
      case RouterGenerator.splashRoute:
        page = const SplashScreen();
        break;
      case RouterGenerator.homeRoute:
        page = const HomeScreen();
        break;
      case RouterGenerator.loginRoute:
        page = const LoginScreen();
        break;
      case RouterGenerator.registerRoute:
        page = RegisterScreen(
          params: setting.arguments as RegisterParams?,
        );
        break;
      case RouterGenerator.editpasswordRoute:
        page = const EditPasswordScreen();
        isSecure = true;
        break;
      case RouterGenerator.shoppingRoute:
        page = const ShoppinngScreen();
        break;
      case RouterGenerator.categoriesRoute: 
        page = const CategoriesScreen();
        break;
      case RouterGenerator.warningRoute:
        page = const warningScreen();
        break;
      case RouterGenerator.searchProductRoute:
        page = SearchScreen(
          payload: setting.arguments as SearchPayloadParam,
        );
        break;
      case RouterGenerator.notificationsRoute:
        page = const NotificationsScreen();
        isSecure = true;
        break;
      case RouterGenerator.checkoutRoute:
        page = const CheckoutScreen();
        break;
      case RouterGenerator.articlesignalRoute:
        page = const ArticleSignalScreen();
        break;
      case RouterGenerator.codeverifyRoute:
        page = CodeVerifyScreen();
        break;
      case RouterGenerator.addcardRoute:
        page = AddCardScreen();
        break;
      case RouterGenerator.profileRoute:
        page = ProfileScreen();
        isSecure = true;
        break;
      case RouterGenerator.profileEditionRoute:
        page = ProfileEditionScreen();
        isSecure = true;
        break;
      case RouterGenerator.myOrdersRoute:
        page = MyOrdersScreen();
        isSecure = true;
        break;
      case RouterGenerator.myAdressRoute:
        page = MyAdressScreen();
        isSecure = true;
        break;
      case RouterGenerator.statuspaymentRoute:
        page = StatusPayement(setting.arguments);
        break;
      case RouterGenerator.addadressRoute:
        page = const AddAdressScreen();
        break;
      case RouterGenerator.resetpasswordRoute:
        page = const ResetPasswordScreen();
        break;
      case RouterGenerator.accountDeletionRoute:
        page =  AccountDeletionScreen();
        break;
      case RouterGenerator.confidentialityRoute:
        page =  ConfidentialityScreen();
        break;
      case detailsRoute:
        page = DetailsScreen(product: setting.arguments as Article);
        break;
      case cartRoute:
        page = const CartScreen();
        break;

      // Onboarding routes
      case onboardingWelcomeRoute:
        page = const WelcomeScreen();
        break;
      case onboardingPhoneVerificationRoute:
        page = const PhoneVerificationScreen();
        break;
      case onboardingPinVerificationRoute:
        page = const PinVerificationScreen();
        break;
      case onboardingBusinessSectorRoute:
        page = const BusinessSectorScreen();
        break;
      case onboardingBusinessTypeRoute:
        page = const BusinessTypeScreen();
        break;
      case onboardingShopLogoQuestionRoute:
        page = const ShopLogoQuestionScreen();
        break;
      case onboardingShopLogoUploadRoute:
        page = const ShopLogoUploadScreen();
        break;
      case onboardingShopNameDescriptionRoute:
        page = const ShopNameDescriptionScreen();
        break;
      case onboardingShopLocationRoute:
        page = const ShopLocationScreen();
        break;
      case onboardingShopPhoneRoute:
        page = const ShopPhoneScreen();
        break;
      case onboardingProductImageQuestionRoute:
        page = const ProductImageQuestionScreen();
        break;
      case onboardingProductImageUploadRoute:
        page = const ProductImageUploadScreen();
        break;
      case onboardingProductNameRoute:
        page = const ProductNameScreen();
        break;
      case onboardingProductDescriptionRoute:
        page = const ProductDescriptionScreen();
        break;
      case onboardingProductPriceRoute:
        page = const ProductPriceScreen();
        break;
      case onboardingProductCategoriesRoute:
        page = const ProductCategoriesScreen();
        break;
      case onboardingAddMoreProductsRoute:
        page = const AddMoreProductsScreen();
        break;
      case onboardingAppPreviewRoute:
        page = const AppPreviewScreen();
        break;
      case onboardingPricingRoute:
        page = const PricingScreen();
        break;
      case onboardingDevelopmentPlanRoute:
        page = const DevelopmentPlanScreen();
        break;
      case onboardingDataPreviewRoute:
        page = const DataPreviewScreen();
        break;
      case onboardingPaymentRoute:
        // Extract shopId from arguments
        final args = setting.arguments as Map<String, dynamic>?;
        final shopId = args?['shopId'] as String?;
        page = PaymentScreen(shopId: shopId);
        break;
      case onboardingPaymentConfirmationRoute:
        page = const PaymentConfirmationScreen();
        break;

      default:
        page = const SplashScreen();
        break;
    }

    bool isAuth = AppRepository().hasUser();

    if (isSecure && !isAuth) {
      page = const LoginScreen();
    }

    return MaterialPageRoute(
      builder: (_) => page,
    );
  }
}
