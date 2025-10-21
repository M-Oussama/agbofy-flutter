import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hive_flutter/adapters.dart';
import '/constants.dart';
import '/core/AppInit.dart';
import '/models/Shop.dart';
import '/screens/home/frames/home_frame.dart';

import '../../core/RouterGenerator.dart';
import '../../core/SocketStreamManager.dart';
import '../../core/repositories/AppRepository.dart';
import '../../core/states_manages/blocs/profile_bloc.dart';
import '../../shared_components/card_action_icon_widget.dart';
import '../cart/frames/cart_frame.dart';
import '../profile/frame/profile_frame.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _pageIndex = 0;
  PageController _pageController = PageController(initialPage: 0);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    SocketStreamManager();
    loadProfile();
  }

  loadProfile() async {
    if (AppRepository().hasUser()) {
      BlocProvider.of<ProfileBloc>(context).add(LoadProfileDataEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: AppInit.hiveSettingBox
          .listenable(keys: ["$storageKey$storageShopSuffix"]),
      builder: (context, box, widget) {
        Shop shop = AppRepository().shop!;
        return Scaffold(
          appBar: AppBar(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                shop.image != null || shop.favicon != null
                    ? CachedNetworkImage(
                        imageUrl: shop.image ?? shop.favicon ?? "",
                        height: 30,
                        width: 30,
                      )
                    : SvgPicture.asset(
                        "assets/icons/Location.svg",
                        color: Colors.white,
                        height: 18,
                      ),
                const SizedBox(width: defaultPadding / 2),
                Text(
                  "${AppRepository().shopName}",
                ),
              ],
            ),
            actions: [
              AppRepository().hasUser()
                  ? IconButton(
                      icon: const Icon(Icons.notifications_rounded),
                      onPressed: () {
                        Navigator.of(context)
                            .pushNamed(RouterGenerator.notificationsRoute);
                      },
                    )
                  : CardActionIconWidget(),
              if (!AppRepository().hasUser())
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(RouterGenerator.loginRoute);
                  },
                  icon: const Icon(
                    CupertinoIcons.profile_circled,
                  ),
                ),
            ],
          ),
          body: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              HomeFrame(),
              CartFrame(),
              ProfileFrame(),
            ],
          ),
          bottomNavigationBar: AppRepository().hasUser()
              ? BottomNavigationBar(
                  currentIndex: _pageIndex,
                  items: [
                    const BottomNavigationBarItem(
                      icon: Icon(Icons.home_filled),
                      label: "Accueil",
                      activeIcon: Icon(Icons.home),
                    ),
                    BottomNavigationBarItem(
                      icon: SizedBox.square(
                        dimension: 26.0,
                        child: Stack(
                          children: [
                            const Positioned.fill(
                                child: Icon(Icons.shopping_cart_outlined)),
                            Positioned(
                              top: 2.0,
                              right: 0,
                              child: ValueListenableBuilder<Box>(
                                  valueListenable: AppInit.hiveSettingBox
                                      .listenable(keys: [
                                    "$storageKey$storageCartSuffix"
                                  ]),
                                  builder: (context, box, widget) {
                                    if (AppRepository().carts.isEmpty)
                                      return const SizedBox();
                                    int _q = AppRepository().carts.fold(
                                        0,
                                        (value, element) =>
                                            (value ?? 0) + element.quantity);
                                    String q = _q < 10 ? "$_q" : "9+";
                                    return Container(
                                      height: 14.0,
                                      width: 14.0,
                                      decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius:
                                              BorderRadius.circular(30)),
                                      child: Center(
                                        child: Text(
                                          "${q}",
                                          style: const TextStyle(
                                              color: Colors.white, fontSize: 8),
                                        ),
                                      ),
                                    );
                                  }),
                            ),
                          ],
                        ),
                      ),
                      label: "Panier",
                      activeIcon: const Icon(Icons.shopping_cart),
                    ),
                    const BottomNavigationBarItem(
                      icon: Icon(Icons.person_outline),
                      label: "Profil",
                      activeIcon: Icon(Icons.person),
                    ),
                  ],
                  onTap: (index) {
                    setState(() {
                      _pageIndex = index;
                    });
                    _pageController.jumpToPage(index);
                  },
                )
              : null,
        );
      },
    );
  }
}
