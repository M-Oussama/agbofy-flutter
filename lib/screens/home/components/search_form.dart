import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../constants.dart';

const OutlineInputBorder outlineInputBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(12)),
  borderSide: BorderSide.none,
);

class SearchForm extends StatefulWidget {
  void Function(String)? onChanged;
  void Function(String?)? onSaved;

  String? initialValue;

  SearchForm({
    super.key,
    required this.onChanged,
    required this.onSaved,
      this.initialValue,
  });

  @override
  State<SearchForm> createState() => _SearchFormState();
}

class _SearchFormState extends State<SearchForm> {
  @override
  Widget build(BuildContext context) {
    return Form(
      child: TextFormField(
        onSaved: widget.onSaved,
        onChanged: widget.onChanged,
        initialValue: widget.initialValue,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: "Recherche...",
          border: outlineInputBorder,
          enabledBorder: outlineInputBorder,
          focusedBorder: outlineInputBorder,
          errorBorder: outlineInputBorder,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(14),
            child: SvgPicture.asset("assets/icons/Search.svg"),
          ),
        ),
      ),
    );
  }
}

/**
 *  suffixIcon: Padding(
    padding: const EdgeInsets.symmetric(
    horizontal: defaultPadding, vertical: defaultPadding / 2),
    child: SizedBox(
    width: 48,
    height: 48,
    child: ElevatedButton(
    style: ElevatedButton.styleFrom(
    //primary: primaryColor,
    shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
    ),
    onPressed: () {},
    child: SvgPicture.asset("assets/icons/Filter.svg"),
    ),
    ),
    ),
 */
