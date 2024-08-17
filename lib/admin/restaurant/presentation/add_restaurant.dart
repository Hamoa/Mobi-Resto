import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geres/admin/restaurant/data/restaurant_model.dart';

import 'package:geres/routes/app_router.dart';
import 'package:geres/shared/locator.dart';
import 'package:geres/shared/widgets/custom_textfield.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_snackbar.dart';
import '../logic/restaurant_bloc.dart';

@RoutePage()
class AddRestaurantScreen extends StatefulWidget {
  final proprioId;
  const AddRestaurantScreen({super.key, required this.proprioId});

  @override
  State<AddRestaurantScreen> createState() => _AddRestaurantState();
}

class _AddRestaurantState extends State<AddRestaurantScreen> {
  late final TextEditingController _nameRestaurantController;
  late final TextEditingController _adressController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _openHourController;
  late final TextEditingController _closeHourController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _siteController;
  late final TextEditingController _latController;
  late final TextEditingController _longController;
  final ImagePicker picker = ImagePicker();
  List<File?> imageList = [];

  @override
  void initState() {
    _nameRestaurantController = TextEditingController();
    _adressController = TextEditingController();
    _descriptionController = TextEditingController();
    _openHourController = TextEditingController();
    _closeHourController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _siteController = TextEditingController();
    _latController = TextEditingController();
    _longController = TextEditingController();
    super.initState();
    imageList = List<File?>.filled(6, null);
  }

  Future<XFile?> getImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: source,
    );
    return image;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter un restaurant")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Nom du restaurant",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              CustomTextField(
                controller: _nameRestaurantController,
                hintText: 'Entrez le nom du restaurant',
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Adresse du restaurant",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              CustomTextField(
                controller: _adressController,
                hintText: 'Entrez l\'adresse du restaurant',
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Description",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              CustomTextField(
                controller: _descriptionController,
                hintText: 'Decrire minutieusement votre entreprise',
                isDrescribleField: true,
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Heure ouverture",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              CustomTextField(
                controller: _openHourController,
                hintText: 'Entrez l\'heure d\'ouverture',
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Heure de fermeture",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              CustomTextField(
                controller: _closeHourController,
                hintText: 'Entrez l\'heure de fermeture',
              ),
              const SizedBox(
                height: 10,
              ),
              const Text("Coordonnées géographiques"),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: CustomTextField(controller: _latController)),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(child: CustomTextField(controller: _longController))
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Téléphone",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              CustomTextField(
                controller: _phoneController,
                hintText: 'Entrez le numéro de téléphone',
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Adresse mail",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              CustomTextField(
                controller: _emailController,
                hintText: 'Entrez l\' adresse mail',
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Site web",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              CustomTextField(
                controller: _siteController,
                hintText: 'Entrez le lien',
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Photos",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 300,
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 5,
                    crossAxisSpacing: 5,
                  ),
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () async {
                        var image = await getImage(ImageSource.gallery);
                        if (image != null) {
                          setState(() {
                            if (index >= 0 && index < imageList.length) {
                              imageList[index] = File(image.path);
                              print(imageList);
                            }
                          });
                        } else {
                          print("error");
                        }
                      },
                      child: Container(
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColors.variantGray,
                          borderRadius: BorderRadius.circular(10),
                          image: imageList[index] != null
                              ? DecorationImage(
                                  image: FileImage(imageList[index]!)
                                      as ImageProvider<Object>,
                                  fit: BoxFit.cover)
                              : null,
                        ),
                        child: imageList.isNotEmpty && imageList[index] != null
                            ? Container()
                            : const Icon(Icons.add),
                      ),
                    );
                  },
                ),
              ),
              BlocBuilder<RestaurantBloc, RestaurantState>(
                  builder: (context, state) {
                return AppButton(
                  bgColor: AppColors.primary,
                  height: 40,
                  width: 150,
                  onPressed: state is RestaurantLoading ? null : _register,
                  child: const Text(
                    'Enregistrer',
                    style: TextStyle(color: AppColors.white),
                  ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }

  _register() {
    List<String> filePaths = imageList.map((file) => file?.path ?? '').toList();
    final uuid = const Uuid().v1();
    final bloc = getIt.get<RestaurantBloc>();
    bloc.add(AddRestaurant(
        res: RestaurantModel(
            id: uuid.toString(),
            restaurantName: _nameRestaurantController.text,
            address: _adressController.text,
            openingHour: _openHourController.text,
            closingHour: _closeHourController.text,
            lat: double.parse(_latController.text),
            long: double.parse(_longController.text),
            phone: _phoneController.text,
            email: _emailController.text,
            siteWeb: _siteController.text,
            photos: filePaths,
            description: _descriptionController.text,
            idProprio: widget.proprioId)));
    bloc.stream.listen((state) {
      if (state is RestaurantLoading) {
        Center(
          child: Container(
            color: AppColors.black,
            child: const CupertinoActivityIndicator(
              animating: true,
              color: AppColors.primary,
            ),
          ),
        );
      }

      if (state is RestaurantSuccess) {
        AppSnackBar.showSuccess(
            message: 'Restaurant créee avec success', context: context);

        Future.delayed(const Duration(seconds: 3), () async {
          context.router.push(TablebordRoute(user: null));
        });
      } else if (state is RestaurantFailure) {
        // Show error message
        AppSnackBar.showError(message: 'Echec', context: context);
      }
    });
  }
}
