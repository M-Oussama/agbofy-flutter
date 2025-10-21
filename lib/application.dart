import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/NavigationService.dart';
import 'core/RouterGenerator.dart';
import 'core/locator.dart';
import 'core/states_manages/ThemeBloc.dart';
import 'core/states_manages/blocs/address_bloc.dart';
import 'core/states_manages/blocs/article_bloc.dart';
import 'core/states_manages/blocs/category_bloc.dart';
import 'core/states_manages/blocs/checkout_bloc.dart';
import 'core/states_manages/blocs/client_notifications_bloc.dart';
import 'core/states_manages/blocs/login_bloc.dart';
import 'core/states_manages/blocs/my_orders_bloc.dart';
import 'core/states_manages/blocs/profile_bloc.dart';
import 'core/states_manages/blocs/profile_edition_bloc.dart';
import 'core/states_manages/blocs/registration_bloc.dart';
import 'core/states_manages/blocs/shop_config_bloc.dart';
import 'core/states_manages/blocs/shop_infos_bloc.dart';

class AgbodyApplication extends StatefulWidget {
  const AgbodyApplication({Key? key}) : super(key: key);

  @override
  State<AgbodyApplication> createState() => _AgbodyApplicationState();
}

class _AgbodyApplicationState extends State<AgbodyApplication> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => ShopConfigBloc()),
        BlocProvider(create: (context) => ShopInfosBloc()),
        BlocProvider(create: (context) => CategoryBloc()),
        BlocProvider(create: (context) => ArticleBloc()),
        BlocProvider(create: (context) => CheckoutBloc()),
        BlocProvider(create: (context) => RegistrationBloc()),
        BlocProvider(create: (context) => LoginBloc()),
        BlocProvider(create: (context) => ProfileBloc()),
        BlocProvider(create: (context) => ProfileEditionBloc()),
        BlocProvider(create: (context) => MyOrdersBloc()),
        BlocProvider(create: (context) => NotificationsBloc()),
        BlocProvider(create: (context) => AddressBloc()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeData>(
        builder: (_, theme) {
          return MaterialApp(
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            navigatorKey: locator<NavigationService>().navigatorKey,
            //supportedLocales: translate.supportedLocales(),
            title: "Agbody",
            theme: theme,
            debugShowCheckedModeBanner: false,
            initialRoute: RouterGenerator.splashRoute,
            themeAnimationCurve: Curves.easeOutCirc,
            //navigatorObservers: [routeObserver],
            onGenerateRoute: (RouteSettings setting) {
              return RouterGenerator.navigate(setting);
            },
          );
        },
      ),
    );
  }
}
