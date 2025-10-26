import 'package:agbofy_merchant_app/Record_view/profile_shop_screen.dart';
import 'package:agbofy_merchant_app/core/params/UpdatePasswordParams.dart';
import 'package:agbofy_merchant_app/customer_screens/account_deletion_screen.dart';
import 'package:agbofy_merchant_app/customer_screens/confidentiality_screen.dart';
import 'package:agbofy_merchant_app/customer_screens/warning_screen.dart';
import 'package:agbofy_merchant_app/security_screens/init_forgot_password_screen.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';

import '../Form/catalog_add_screen.dart';
import '../Form/category_add_screen.dart';
import '../Form/delivery_add_screen.dart';
import '../Form/delivery_update_screen.dart';
import '../Form/settings_screen.dart';
import '../Listing/catalog_screen.dart';
import '../Listing/category_screen.dart';
import '../Listing/delivery_person_screen.dart';
import '../Listing/home_screen.dart';
import '../components/widgets/title_widget.dart';
import '../customer_screens/account_setting_screen.dart';
import '../customer_screens/notification_customer_screen.dart';
import '../Listing/opening_time_screen.dart';
import '../Listing/orders_screen.dart';
import '../Record_view/catalog_detail_produit_screen.dart';
import '../Record_view/delivery_detail_screen.dart';
import '../Record_view/orders_detail_screen.dart';
import '../customer_screens/profile_account_customer_screen.dart';
import '../customer_screens/security_account_customer_screen.dart';
import '../customer_screens/settings_customer_screen.dart';
import '../customer_screens/shop/create_shop_screen.dart';
import '../customer_screens/shop/liste_shop_screen.dart';
import '../layout/customer_layout.dart';
import '../layout/layout.dart';
import '../layout/main_layout.dart';
import '../security_screens/code_verify_screen.dart';
import '../security_screens/edit_password_forgot_screen.dart';
import '../security_screens/login_screen.dart';
import '../security_screens/register_screen.dart';
import 'app_init.dart';

class RouterGenerator {
  static const String dashboard = '/';
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';

  // forgot password
  static const String forgotPasswordRoute = '/forgot-password';
  static const String verifyCodeRoute = '/verify-code';
  static const String editPasswordForgotRoute = '/edit-password-forgot';

  //
  static const String home = '/home-screen';
  static const String catalog = '/catalog-screen';
  static const String catalogadd = '/catalog-add-screen';
  static const String catalogdetailproduit = '/catalog-detail-produit-screen';
  static const String category = '/category-screen';
  static const String categoryadd = '/category-add-screen';
  static const String delivery = '/delivery-screen';
  static const String deliveryadd = '/delivery-add-screen';
  static const String deliveryUpdate = '/delivery-update-screen';
  static const String deliverydetail = '/delivery_detail_screen';
  static const String orders = '/orders-screen';
  static const String ordersdetail = '/orders-detail-screen';
  static const String openingtime = '/opening-time-screen';
  static const String settings = '/settings-screen';
  static const String accountsetting = '/account-setting-screen';

  // Customer
  static const String settingsCustomer = '/settings-customer-screen';
  static const String profileAccountCustomer =
      '/profile-account-customer-screen';
  static const String listeShopCustomer = '/shop-customer-screen';
  static const String createShopCustomer = '/shop-create-customer-screen';
  static const String updateShopCustomer = '/shop-update-customer-screen';
  static const String detailsShopCustomer = '/shop-details-customer-screen';
  static const String securityAccountCustomer =
      '/setting-account-customer-screen';
  static const String notificationCustomer = '/notification-customer-screen';
  static const warningCustomer = "/warning-customer-screen";
  static const confidentialityCustomer = "/confidentiality-customer-screen";
  static const accountDeleteCustomer = "/account-delete-customer-screen";
  static const String profileCustomer = '/profile';
  static const String editionProfileCustomer = '/profile-edition';

  static String? currentRoute;

  static Route<dynamic> navigate(RouteSettings setting) {
    if (kDebugMode) {
      print("-----------------------------------------------------------");
      print("----------------navigate to ${setting.name}----------------");
      print(setting);
      print("-----------------------------------------------------------");
    }
    currentRoute = setting.name;
    AppInit.hiveSettingBox.put("current_page_route", currentRoute);
    Widget page = const HomeScreen();

    Widget? layout;
    String? title;

    switch (setting.name) {
      case loginRoute:
        page = const LoginScreen();
        layout = Layout(pageScreen: page);
        break;
      case registerRoute:
        page = const RegisterScreen();
        layout = Layout(pageScreen: page);
        break;

      case forgotPasswordRoute:
        page = const InitForGotPasswordScreen();
        layout = Layout(pageScreen: page);
        break;
      case verifyCodeRoute:
        page =
            VerifyCodeScreen(param: setting.arguments as UpdatePasswordParams);
        layout = Layout(pageScreen: page);
        break;
      case editPasswordForgotRoute:
        page = EditPasswordForgotScreen(
            param: setting.arguments as UpdatePasswordParams);
        layout = Layout(pageScreen: page);
        break;
      case home:
        page = const HomeScreen();
        title = "Accueil";
        break;
      case catalog:
        page = CatalogScreen();
        title = "Catalogue";
        break;
      case catalogdetailproduit:
        title = "Catalogue";
        page = CatalogDetailProduitScreen(
          articleId: setting.arguments as dynamic,
        );
        break;
      case catalogadd:
        title = "Catalogue";
        page = const CatalogAddScreen();
        break;
      case deliverydetail:
        title = "Livreurs";
        page = DeliveryDetailScreen(
          deliveryId: setting.arguments as String,
        );
        break;
      case deliveryadd:
        title = "Livreurs";
        page = const DeliveryAddScreen();
        break;
      case deliveryUpdate:
        title = "Livreurs";
        page = DeliveryUpdateScreen(
          id: setting.arguments as String,
        );
        break;
      case delivery:
        title = "Livreurs";
        page = DeliveryScreen();
        break;
      case categoryadd:
        title = "Catégories";
        page = const CategoryAddScreen();
        break;

      case category:
        title = "Catégories";
        page = CategoryScreen();
        break;
      case orders:
        title = "Commandes";
        page = const OrdersScreen();
        break;
      case ordersdetail:
        title = "Commandes";
        page =   OrdersDetailScreen(
          orderId: setting.arguments as String
        );
        break;
      case openingtime:
        page = OpeningTimeScreen();
        break;
      case settings:
        page = const SettingsScreen();
        break;
      case detailsShopCustomer:
       title = "Information du compte";
        page = const ProfileShopScreen();
        break;
      case warningCustomer:
       title = "Supression du compte";
        page = const warningScreen();
        break;
      case accountDeleteCustomer:
       title = "Suppression du compte";
        page = const AccountDeletionScreen();
        break;
      case confidentialityCustomer:
       title = "Confidentialté";
        page = const ConfidentialityScreen();
        break;
      case notificationCustomer:
      title = "Notifications";
        page = const NotificationCustomerScreen();
        break;
        
      case accountsetting:
        page = const AccountSettingScreen();
        break;
     
      //
      case settingsCustomer:
        layout = const CustomerLayout(
          pageScreen: SettingCustomerScreen(),
          title: 'Paramettres',
        );
        break;
      case listeShopCustomer:
        layout = const CustomerLayout(
          pageScreen: ListeShopCustomerScreen(),
          title: 'Liste de mes boutiques',
        );
        break;
      case createShopCustomer:
        layout = const CustomerLayout(
            pageScreen: CreateShopScreen(), 
            title: 'Créer une boutique');
        break;
      case profileAccountCustomer:
        layout = const CustomerLayout(
          pageScreen: ProfileAccountCustomerScreen(),
          title: 'Mon profil',
        );
     
      case securityAccountCustomer:
        layout = const CustomerLayout(
          pageScreen: SecurityAccountCustomerScreen(),
          title: 'Sécurité',
        );
        break;
      default:
        page = const HomeScreen();
    }
    layout ??= MainLayout(
      pageScreen: page,
      title: title,
    );
    return MaterialPageRoute(builder: (_) => layout!);
  }
}
