import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geres/routes/app_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';
import 'package:uuid/uuid.dart';

import '../shared/locator.dart';
import '../shared/theme/app_colors.dart';
import '../shared/widgets/app_button.dart';
import '../shared/widgets/app_snackbar.dart';
import '../shared/widgets/custom_textfield.dart';
import 'data/model/menu_model.dart';
import 'data/repository/menu_repository.dart';
import 'logic/bloc/menu_bloc.dart';

class AddMenuWidget extends StatefulWidget {
  final String? idresto;
  const AddMenuWidget({super.key, required this.idresto});

  @override
  State<AddMenuWidget> createState() => _AddMenuWidgetState();
}

class _AddMenuWidgetState extends State<AddMenuWidget> {
  late MenuRepository menuServices;
  //final _formKey = GlobalKey<FormState>();
  final _name_platController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _priceController = TextEditingController();
  final _durationController = TextEditingController();
  final _rateController = TextEditingController();
  bool _switchValue = false;
  File? _image;

  Future<XFile?> getImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
    );
    return image;
  }

  @override
  void initState() {
    // TODO: implement initState
    menuServices = new MenuRepository();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuBloc, MenuState>(builder: (context, state) {
      if (state is MenuLoading) {
        return const Center(
          child: CupertinoActivityIndicator(
            color: AppColors.secondary,
            radius: 25,
          ),
        );
      }
      return Column(
        children: [
          Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.only(top: 10),
            padding: const EdgeInsets.all(4.0),
            width: 120,
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 5,
                ),
                const Text(
                  "Image du plat",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                const SizedBox(
                  height: 5,
                ),
                GestureDetector(
                    onTap: () async {
                      var image = await getImage();
                      if (image != null) {
                        setState(() {
                          _image = File(image.path);
                        });
                      } else {
                        if (mounted) {
                          AppSnackBar.showError(
                            message: "Aucune image selectionnee",
                            context: context,
                          );
                        }
                      }
                    },
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.09,
                      width: 100,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.gray),
                        image: DecorationImage(
                          image: _image != null
                              ? FileImage(_image!)
                              : const AssetImage(
                                      'assets/images/nobody_male.jpg')
                                  as ImageProvider,
                          fit: BoxFit.cover, // Apply BoxFit.cover here
                        ),
                      ),
                    )),
                const SizedBox(
                  height: 5,
                ),
                const Text(
                  "Nom du plat",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                CustomTextField(
                  controller: _name_platController,
                  hintText: 'Entrez le nom du plat',
                ),
                const SizedBox(height: 10),
                const Text(
                  "Description",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                CustomTextField(
                  controller: _descriptionController,
                  hintText: 'Plus de détails...',
                  isDrescribleField: true,
                ),
                const SizedBox(height: 10),
                const Text(
                  "Quelques Ingredients",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                CustomTextField(
                  controller: _ingredientsController,
                  hintText: '.......',
                  isDrescribleField: true,
                ),
                const SizedBox(height: 10),
                const Text(
                  "Prix",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                CustomTextField(
                  controller: _priceController,
                  hintText: 'Entrez un prix',
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Durée',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500)),
                          CustomTextField(
                            controller: _durationController,
                            suffixText: 'min',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Notation",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                          CustomTextField(controller: _rateController)
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text('Est disponible ?'),
                Switch(
                  activeColor: AppColors.secondary,
                  value: _switchValue,
                  onChanged: (value) {
                    setState(() {
                      _switchValue = value;
                    });
                  },
                ),
                const SizedBox(
                  height: 2,
                ),
                AppButton(
                  onPressed: () async {
                    final uuid = const Uuid().v1();
                    var data;
                    if (_image != null) {
                      var imageUrl = await menuServices.uploadImage(
                          uuid.toString(), _image!);
                      data = imageUrl;
                      print(data);
                    }
                    var bloc = getIt.get<MenuBloc>();
                    bloc.add(AddMenuRequest(
                      men: MenuModel(
                        id: uuid.toString(),
                        name_plat: _name_platController.text,
                        description: _descriptionController.text,
                        ingredients: _ingredientsController.text,
                        price: double.parse(_priceController.text),
                        image: data,
                        is_available: _switchValue,
                        id_resto: widget.idresto.toString(),
                        duration: int.parse(_durationController.text),
                        rate: double.parse(_rateController.text),
                        favories: [],
                      ),
                    ));
                    bloc.stream.listen((state) {
                      if (state is MenuSuccess) {
                        showTopSnackBar(
                          Overlay.of(context),
                          const CustomSnackBar.success(
                            message: "Enregistrement éffectué avec succès",
                          ),
                        );
                        context.router.popUntil(
                          MenusRoute(idresto: widget.idresto) as RoutePredicate,
                        );
                      }
                      if (state is MenuFailure) {
                        showTopSnackBar(
                          Overlay.of(context),
                          const CustomSnackBar.error(
                            message: 'Echec dans l\'enregistrement',
                          ),
                        );
                      }
                    });
                  },
                  width: double.infinity,
                  bgColor: AppColors.secondary,
                  child: const Text(
                    'Créer',
                    style: TextStyle(
                        color: AppColors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500),
                  ),
                )
              ],
            ),
          ),
        ],
      );
    });
  }
}
