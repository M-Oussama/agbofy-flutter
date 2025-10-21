import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/states_manages/blocs/my_orders_bloc.dart';
import '../../shared_components/order_item.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  List<dynamic> orders = [];
  bool loading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    loadData();
  }

  loadData() async {
    BlocProvider.of<MyOrdersBloc>(context).add(LoadMyOrdersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes commandes"),
      ),
      body: BlocListener<MyOrdersBloc, MyOrdersState>(
        listener: (context, state) {
          setState(() {
            loading = state is MyOrdersLoading;
          });

          if (state is MyOrdersSuccess) {
            setState(() {
              orders = state.orders ?? [];
            });
          } else if (state is MyOrdersError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(state.error ?? "Une erreur s'est produite"),
            ));
          }
        },
        child: Visibility(
          visible: loading || orders.isEmpty,
          replacement: ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) { 
              return OrderItem(
                order: orders[index],
              )   ;
            },
          ),
          child: Center(
            child: loading
                ? SizedBox(
                    height: 50,
                    width: 50,
                    child: CircularProgressIndicator(),
                  )
                : Text("Aucune commande"),
          ),
        ),
      ),
    );
  }
}
