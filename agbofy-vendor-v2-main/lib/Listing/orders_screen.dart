import 'package:agbofy_merchant_app/core/enums/statusOrder.dart';
import 'package:agbofy_merchant_app/core/models/StatsShop.dart';
import 'package:agbofy_merchant_app/core/state_manager/order_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/orders/item_card.dart';
import '../components/orders/orders_card.dart';
import '../components/orders/orders_list.dart';
import '../components/shared/empty_widget.dart';
import '../components/widgets/header_page_widget.dart';
import '../core/constants.dart';
import '../core/models/Order.dart';
import '../core/router_generator.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  bool isListVisible = true;
  bool isMapVisible = false;
  int selectedIndex = 0;
  List<Order> orders = [];
  bool isLoading = false;
  bool statsIsLoading = false;

  StatsShop? statsShop;

  @override
  void initState() {
    fetchDatas();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OrderBloc, OrderState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is OrderLoading;
          statsIsLoading = state is StatsShopLoading;
        });

        if (state is ListOrdersLoaded) {
          setState(() {
            orders = state.orders;
          });
        }
        if (state is StatsShopSuccess) {
          setState(() {
            statsShop = state.data;
          });
        }
      },
      child: RefreshIndicator(
        onRefresh: () async {
          fetchDatas();
        },
        child: ListView(
          children: [
            if (isLoading)
              const LinearProgressIndicator(
                borderRadius: BorderRadius.all(Radius.circular(10.0)),
              ),
            if (orders.isEmpty || isLoading)
              Center(
                child: EmptyWidget(
                  emptyText: "Aucune commande reÃ§ue",
                  loading: isLoading,
                ),
              ),
            if (orders.isNotEmpty && !isLoading)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  HeaderPageWidget(
                    showDisplayMode: false,
                    onDisplayList: () {
                      setState(() {
                        isListVisible = true;
                        // isMapVisible = false;
                      });
                    },
                    onDisplayGrid: () {
                      setState(() {
                        isListVisible = false;
                        // isMapVisible = false;
                      });
                    },
                    onSearch: (query) {},
                    /*onMapPressed: () {
                      setState(() {
                        // isListVisible = false;
                        // isMapVisible = true;
                      });
                    },*/
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              ...titleListOrders.asMap().entries.map((e) {
                                var index = e.key;
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = index;
                                    });
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 4),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: selectedIndex == index
                                          ? primaryColor
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(20.0),
                                      border: Border.all(
                                        color: selectedIndex == index
                                            ? Colors.transparent
                                            : blackColor,
                                      ),
                                    ),
                                    child: Text(
                                      titleListOrders[index],
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall!
                                          .copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 10,
                                            color: selectedIndex == index
                                                ? Colors.white
                                                : blackColor,
                                          ),
                                    ),
                                  ),
                                );
                              })
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    alignment: Alignment.center,
                    margin: const EdgeInsets.symmetric(horizontal: 10)
                        .copyWith(bottom: 10),
                    child: SpGrid(
                      crossAlignment: WrapCrossAlignment.center,
                      alignment: WrapAlignment.spaceEvenly,
                      // runAlignment: WrapAlignment.spaceBetween,
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        ...OrderItemList.map(
                          (e) {
                            var stats = e.cardStatus;
                            if (stats == STATUS_ORDER.DELIVRED) {
                              e.title = (statsShop?.totalDeliveredOrders ?? 0)
                                  .toString();
                            } else if (stats == STATUS_ORDER.CREATED) {
                              e.title =
                                  (statsShop?.totalOrders ?? 0).toString();
                            } else if (stats == STATUS_ORDER.ONGOING) {
                              e.title =
                                  (statsShop?.totalDeliveriesInProgress ?? 0)
                                      .toString();
                            } else if (stats == STATUS_ORDER.CANCEL) {
                              e.title = (statsShop?.totalCanceledOrders ?? 0)
                                  .toString();
                            }
                            return SpGridItem(
                              xs: 6,
                              sm: 6,
                              md: 3,
                              child: ItemCard(data: e),
                            );
                          },
                        )
                      ],
                    ),
                  ),
                  if (isListVisible)
                    OrdersList(data: orders)
                  /*else if (isMapVisible)
                    const OrdersMap()*/
                  else
                    Container(
                      width: MediaQuery.of(context).size.width,
                      margin: const EdgeInsets.symmetric(horizontal: 20)
                          .copyWith(top: 10),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(
                          Radius.circular(14),
                        ),
                      ),
                      child: SpGrid(
                        spacing: 10,
                        runSpacing: 10,
                        children: ordersList.asMap().entries.map((entry) {
                          int index = entry.key;
                          return SpGridItem(
                            lg: 3,
                            md: 3,
                            sm: 6,
                            xs: 12,
                            child: OrdersCard(
                              index: index,
                              data: ordersList[index],
                              onTap: () {
                                Navigator.of(context)
                                    .pushNamed(RouterGenerator.ordersdetail);
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                ],
              )
          ],
        ),
      ),
    );
  }

  void fetchDatas() {
    BlocProvider.of<OrderBloc>(context).add(FetchListOrdersEvent());
    BlocProvider.of<OrderBloc>(context).add(FetchStatsShop());
  }
}

