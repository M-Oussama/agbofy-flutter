import 'package:agbofy_merchant_app/core/models/Category.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/article_bloc.dart';
import 'package:agbofy_merchant_app/core/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../components/catalog/fragments/catalog_step_one.dart';
import '../components/catalog/fragments/catalog_step_three.dart';
import '../components/catalog/fragments/catalog_step_two.dart';
import '../components/catalog/top_bar_add_product.dart';
import '../components/shared/Stepper.dart';
import '../components/widgets/toggle_action_button.dart';
import '../core/constants.dart';
import '../core/params/CreateArticleParams.dart';
import '../core/params/StepOneParams.dart';
import '../core/params/StepThreeParams.dart';
import '../core/params/StepTwoParams.dart';
import '../core/state_manager/bloc/category_bloc.dart';

class CatalogAddScreen extends StatefulWidget {
  const CatalogAddScreen({super.key});

  @override
  State<CatalogAddScreen> createState() => _CatalogAddScreenState();
}

class _CatalogAddScreenState extends State<CatalogAddScreen> {
  int currentStep = 0;

  final GlobalKey<CatalogStepOneState> _stepOneKey =
      GlobalKey<CatalogStepOneState>();
  final GlobalKey<CatalogStepTwoState> _stepTwoKey =
      GlobalKey<CatalogStepTwoState>();
  final GlobalKey<CatalogStepThreeState> _stepThreeKey =
      GlobalKey<CatalogStepThreeState>();

  bool isLoading = false;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final List<Category> _dropdownCategoriesItems = [];
  CreateArticleParams createArticleParams =
      CreateArticleParams(name: '', categoryId: "");

  Future<bool> validateForm() async {
    if (currentStep == 0 && _stepOneKey.currentState!.isValid) {
      StepOneParams value = await _stepOneKey.currentState!.valueForm;
      createArticleParams.categoryId = value.category;
      createArticleParams.name = value.name;
      createArticleParams.description = value.description;
      createArticleParams.multipartFiles = value.multipartFiles;
      createArticleParams.images = value.images;
      return true;
    } else if (currentStep == 1) {
      StepTwoParams value = _stepTwoKey.currentState!.valueForm;
      createArticleParams.price = value.price;
      createArticleParams.quantity = value.quantity;
      return true;
    } else if (currentStep == 2) {
      StepThreeParams value = _stepThreeKey.currentState!.valueForm;
      createArticleParams.otherCategories = value.otherCategories;
      return true;
    }

    return false;
  }

  List<Widget> get fragments => [
        CatalogStepOne(
            dropdownCategoriesItems: _dropdownCategoriesItems,
            key: _stepOneKey,
            oldSelected: createArticleParams),
        CatalogStepTwo(key: _stepTwoKey, oldSelected: createArticleParams),
        CatalogStepThree(
            categoriesItems: _dropdownCategoriesItems,
            key: _stepThreeKey,
            oldSelected: createArticleParams),
      ];

  @override
  void initState() {
    BlocProvider.of<CategoryBloc>(context).add(FetchDropdownCategoriesEvent());
    super.initState();
  }

  double get width => MediaQuery.of(context).size.width;

  double get height => MediaQuery.of(context).size.height;

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CategoryBloc, CategoryState>(
          listener: (context, state) {
            setState(() {
              isLoading = state is CategoryLoading;
            });

            if (state is DropdownCategoriesLoaded) {
              _dropdownCategoriesItems.addAll(state.data);
              setState(() {});
            }
          },
        ),
        BlocListener<ArticleBloc, ArticleState>(
          listener: (context, state) {
            setState(() {
              isLoading = state is ArticleLoading;
            });

            if (state is CreateArticleSuccess) {
              scaffoldMessenger(context, state.message, color: Colors.green);
              Navigator.of(context).pop();
            }
            if (state is CreateArticleError) {
              scaffoldMessenger(context, state.message, color: Colors.red);
            }
          },
        ),
      ],
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: SIZE),
        width: width,
        height: height,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const TopBarAddProduct(),
              StepperApp(
                currentStepIndex: currentStep,
                lengthItems: fragments.length,
              ),
              Container(
                width: width,
                padding: EdgeInsets.all(SIZE),
                margin: EdgeInsets.symmetric(vertical: SIZE),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: boxShadowSM,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(14),
                  ),
                ),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(14)),
                    ),
                    child: fragments[currentStep],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ToggleActionButton(
                      loading: isLoading,
                      onCancel: () {
                        if (currentStep > 0) {
                          setState(() {
                            currentStep--;
                          });
                        }
                      },
                      onValidate: () async {
                        print(
                            'currentStep => fragments.length ${currentStep} ${fragments.length}');
                        if (currentStep < fragments.length - 1) {
                          if (await validateForm()) {
                            setState(() {
                              currentStep++;
                            });
                          }
                        } else if (currentStep >= fragments.length - 1) {
                          BlocProvider.of<ArticleBloc>(context)
                              .add(SubmitCreateArticleEvent(
                            data: createArticleParams,
                          ));
                        }
                      },
                      labelCancel: currentStep > 0 ? "PrÃ©cÃ©dent" : "Annuler",
                      labelValidation: currentStep < fragments.length - 1
                          ? "Suivant"
                          : "Enregistrer",
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}


