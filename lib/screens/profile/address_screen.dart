import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/states_manages/blocs/address_bloc.dart';
import '../../shared_components/order_item.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  List<dynamic> orders = [];
  bool loading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    loadData();
  }

  loadData() async {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes adresse"),
      ),
      body: BlocListener<AddressBloc, AddressState>(
        listener: (context, state) {
          setState(() {
            loading = state is AddressLoading;
          });

          if (state is AddressSuccess) {
            setState(() {
              //orders = state.orders ?? [];
            });
          } else if (state is AddressError) {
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
              );
            },
          ),
          child: Center(
            child: loading
                ? SizedBox(
                    height: 50,
                    width: 50,
                    child: CircularProgressIndicator(),
                  )
                : Text("Aucune adresse"),
          ),
        ),
      ),
    );
  }
}
