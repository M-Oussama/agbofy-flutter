import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import '/constants.dart';
import '/core/extensions.dart';
import '/core/repositories/AppRepository.dart';
import '/models/Product.dart';
import '/models/article.dart';
import '/models/cart.dart';

import '../../core/RouterGenerator.dart';
import '../../shared_components/PreviewImageScreen.dart';
import '../../shared_components/card_action_icon_widget.dart';
import '../../shared_components/circular_indicator_pager.dart';
import 'components/color_dot.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({Key? key, required this.product}) : super(key: key);

  final Article product;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late PageController _controllerImage;

  int currentSliderValue = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _controllerImage = PageController(
      initialPage: 0,
      viewportFraction: 0.98,
    );
  }

  void getChangedPageAndMoveBar(int page) {
    currentSliderValue = page;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFFEFEFF2),
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(
          widget.product.getName(),
        ),
        actions: [
          CardActionIconWidget(),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            bottom: 1.8 * (size.height * (0.3)),
            child: Stack(
              children: [
                Positioned.fill(
                  child: widget.product.images == null ||
                          (widget.product.images ?? []).isEmpty
                      ? Expanded(
                          child: Image.asset(
                            "assets/images/placeholder.png",
                          ),
                        )
                      : PageView(
                          controller: _controllerImage,
                          children: [
                            ...(widget.product.images ?? []).map(
                              (e) => GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => PreviewImageScreen(
                                        files: widget.product.images ?? [],
                                      ),
                                    ),
                                  );
                                },
                                child: CachedNetworkImage(
                                  imageUrl: widget.product.images![0],
                                  fit: BoxFit.cover,
                                  placeholder: (_, __) {
                                    return Image.asset(
                                      "assets/logos/logo.png",
                                      height: 132,
                                    );
                                  },
                                ),
                              ),
                            )
                          ],
                        ),
                ),
                Positioned(
                  bottom: 32,
                  left: 0,
                  right: 0,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Expanded(
                        child: Container(
                          height: 40,
                          padding: const EdgeInsets.all(15),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              for (int i = 0;
                                  i < (widget.product.images ?? []).length;
                                  i++)
                                if (i == currentSliderValue) ...[
                                  CircleIndicatorBar(true,
                                      indicatorColor: Colors.white)
                                ] else
                                  CircleIndicatorBar(false,
                                      indicatorColor: Colors.white),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // pageView
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.4,
                  child: const Column(
                    children: [],
                  ),
                ),
                const SizedBox(height: defaultPadding * 1.5),
              ],
            ),
          ),
          Positioned.fill(
            top: size.height * 0.3,
            child: Container(
              padding: const EdgeInsets.fromLTRB(defaultPadding,
                  defaultPadding * 2, defaultPadding, defaultPadding),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(defaultBorderRadius * 3),
                  topRight: Radius.circular(defaultBorderRadius * 3),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.product.getName(),
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        const SizedBox(width: defaultPadding),
                        Text(
                          "${widget.product.price ?? 0}".formatCurrency(),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(vertical: defaultPadding),
                      child: Text(
                        "${widget.product.getDescription()}",
                      ),
                    ),
                    const SizedBox(height: defaultPadding * 2),
                    GestureDetector(
                      onTap: () {
                       AppRepository().addProductToCart(
                            Cart(article: widget.product, quantity: 1)) ;
                       ScaffoldMessenger.of(context).showSnackBar(
                         SnackBar(
                             content: Row(
                               children: [
                                 Lottie.asset(
                                   "assets/animations/check.zip",
                                   height: 40
                                 ),
                                 const Text("Produit ajouté au panier",
                                 style: TextStyle(color: Colors.black, fontSize: 16)),
                               ],
                             ),
                             action: SnackBarAction(
                               label: "Voir",
                                textColor: primaryColor,
                               onPressed: () {
                                 Navigator.of(context)
                                     .pushNamed(RouterGenerator.shoppingRoute);
                               },
                             ),
                             backgroundColor:Colors.white,
                             shape: RoundedRectangleBorder(
                               borderRadius: BorderRadius.circular(12),
                               side: const BorderSide(color: Colors.black12),
                             ),
                           //margin: const EdgeInsets.all(10),
                           padding: const EdgeInsets.all(10),
                           behavior: SnackBarBehavior.floating,
                         ),
                       );
                      },
                      child: Container(
                        width: size.width,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppRepository().alreadyInCart(widget.product)
                              ? secondaryColor
                              : primaryColor,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(12)),
                        ),
                        child: Text(
                          AppRepository().alreadyInCart(widget.product)
                              ? "Retirer du panier"
                              : "Ajouter au panier",
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
