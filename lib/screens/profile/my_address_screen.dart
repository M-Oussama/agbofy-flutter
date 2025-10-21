import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../constants.dart';
import '../../core/states_manages/blocs/address_bloc.dart';
import '../../models/Address.dart';
import '../../shared_components/address_item.dart';

class MyAdressScreen extends StatefulWidget {
  const MyAdressScreen({super.key});

  @override
  State<MyAdressScreen> createState() => _MyAdressScreenState();
}

class _MyAdressScreenState extends State<MyAdressScreen> {
  List<Address> address = [];
  bool loading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    loadData();
  }

  loadData() async {
    BlocProvider.of<AddressBloc>(context).add(LoadMyAddresssEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes adresses"),
      ),
      body: BlocListener<AddressBloc, AddressState>(
        listener: (context, state) {
          setState(() {
            loading = state is AddressLoading;
          });

          if (state is AddressLoadingSucces) {
            setState(() {
              address = state.myAddress ?? [];
            });
          }
          else if(state is DeleteAddressSuccess) {
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(state.message ?? "Addresse supprmée avec success"),
            ));
            loadData();
          }
          else if (state is AddressError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(state.error ?? "Une erreur s'est produite"),
            ));
          }
        },
        child: RefreshIndicator(
           onRefresh: () async {
            loadData();
          },
          child: Visibility(
            visible: loading || address.isEmpty,
            replacement: ListView.builder(
              itemCount: address.length,
              itemBuilder: (context, index) {
                return AdressItem(
                  address: address[index],
                  onDelete: () {
                    _showDeleteDialog(
                        context,
                        address[index].id!,
                        // ignore: unnecessary_string_interpolations
                        '${address[index].getAdressName() ?? ""}');
                  },
                );
              },
            ),
            child: Center(
              child: loading
                  ? const SizedBox(
                      height: 50,
                      width: 50,
                      child: CircularProgressIndicator(),
                    )
                  : const Text("Aucune adresse"),
            ),
          ),
        ),
      ),
    );
  }
}

void _showDeleteDialog(
    BuildContext context, String? addressId, String? addressName) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        // ignore: unnecessary_brace_in_string_interps
        content: Text('Suprimer  "${addressName}" ?'),
        actions: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: const Text(
                    'Annuler',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: primaryColor,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () async {
                  Navigator.of(context).pop();
                  BlocProvider.of<AddressBloc>(context)
                      .add(DeleteMyAddresssEvent(id: addressId));
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal:8,vertical: 4),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.0),
                      color: Colors.red),
                  child: const Text(
                    'Suprimer',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      );
    },
  );
}

