import 'dart:io';

import 'package:agbofy_merchant_app/core/state_manager/bloc/category_bloc.dart';
import 'package:agbofy_merchant_app/core/utils.dart';
import 'package:dio/dio.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

import '../components/shared/modals.dart';
import '../components/top_bar_add.dart';
import '../components/widgets/toggle_action_button.dart';
import '../core/constants.dart';
import '../core/params/CreateCategoryParams.dart';

class CategoryAddScreen extends StatefulWidget {
  const CategoryAddScreen({super.key});

  @override
  State<CategoryAddScreen> createState() => _CategoryAddScreenState();
}

class _CategoryAddScreenState extends State<CategoryAddScreen> {
  int currentStep = 0;

  XFile? _selectedCategoryImage;
  MultipartFile? categoryImageMultipart;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  double get width => MediaQuery.of(context).size.width;

  double get height => MediaQuery.of(context).size.height;

  @override
  Widget build(BuildContext context) {
    return BlocListener<CategoryBloc, CategoryState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is CategoryLoading;
        });

        if (state is CreateCategorySuccess) {
          scaffoldMessenger(context, state.message, color: Colors.green);
          Navigator.pop(context);
        }
        if (state is CreateCategoryError) {
          scaffoldMessenger(context, state.message, color: Colors.red);
        }
      },
      child: SizedBox(
        width: width,
        height: height,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const TopBarAdd(),
              Container(
                margin: EdgeInsets.symmetric(horizontal: SIZE).copyWith(bottom: SIZE),
                padding: EdgeInsets.all(SIZE),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: boxShadowSM,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(14),
                  ),
                ),
                child: Form(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  key: _formKey,
                  child: Column(
                    children: [
                      Container(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Image de votre catÃ©gorie",
                          style: Theme.of(context).textTheme.labelMedium!,
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              XFile? selectedImage =
                                  await Modals.getImage(context, FROM_GALLERY);
                              if (selectedImage != null) {
                                _selectedCategoryImage = selectedImage;
                                categoryImageMultipart =
                                    await MultipartFile.fromFile(
                                        selectedImage.path);

                                setState(() {});
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8.0),
                              alignment: Alignment.center,
                              child: DottedBorder(
                                radius: const Radius.circular(6),
                                dashPattern: const [6, 6],
                                color: primaryColor,
                                strokeWidth: 1.0,
                                borderType: BorderType.RRect,
                                child: Container(
                                  constraints: BoxConstraints(
                                      maxWidth: height / 7,
                                      maxHeight: height / 7),
                                  child: Center(
                                      child: (_selectedCategoryImage != null
                                          ? Image.file(
                                              File(
                                                  _selectedCategoryImage!.path),
                                              width: height / 12,
                                              height: height / 12,
                                            )
                                          : SvgPicture.asset(
                                              "assets/images/Image.svg",
                                              width: height / 12,
                                              height: height / 12,
                                              color: primaryColor,
                                            ))),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      Container(
                        padding: EdgeInsets.only(bottom: 10, top: SIZE),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Quel est le nom de votre catÃ©gorie ?",
                          style: Theme.of(context).textTheme.labelMedium!,
                          maxLines: 2,
                          textAlign: TextAlign.start,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      TextFormField(
                        controller: _nameController,
                        keyboardType: TextInputType.text,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: "Ex : Chaussure , iPhone 15",
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Veuillez saisir le nom de la catÃ©gorie";
                          }
                          return null;
                        },
                      ),
                      //
                      Container(
                          padding: EdgeInsets.only(bottom: 10, top: SIZE),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Descriptif de votre catÃ©gorie ?",
                            style: Theme.of(context).textTheme.labelMedium!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.start,
                          )),
                      TextFormField(
                        maxLines: 7,
                        controller: _descriptionController,
                        keyboardType: TextInputType.text,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ToggleActionButton(
                      loading: isLoading,
                      onCancel: () {
                        _nameController.clear();
                        _descriptionController.clear();
                        setState(() {
                          _selectedCategoryImage = null;
                        });
                      },
                      onValidate: () {
                        if (_selectedCategoryImage == null) {
                          scaffoldMessenger(context, "Chosissez une image svp");
                          return;
                        }
                        if (_nameController.text.isEmpty) {
                          scaffoldMessenger(context,
                              "Veuillez saisir le nom de la catÃ©gorie");
                          return;
                        }
                        BlocProvider.of<CategoryBloc>(context).add(
                          SubmitCreateCategoryEvent(
                            data: CreateCategoryParams(
                              name: _nameController.text,
                              description: _descriptionController.text,
                              image: categoryImageMultipart,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

