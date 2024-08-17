import 'package:auto_route/auto_route.dart';
import 'package:customizable_datetime_picker/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geres/auth/data/models/role.dart';
import 'package:geres/personnel/data/models/cook_model.dart';
import 'package:geres/personnel/data/models/manager_model.dart';
import 'package:geres/personnel/data/models/server_model.dart';
import 'package:geres/shared/widgets/custom_textfield.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';
import 'package:uuid/uuid.dart';

import '../../auth/logic/cubit/auth_cubit.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/widgets/app_button.dart';

@RoutePage()
class AddEmployeeScreen extends StatefulWidget {
  final idResto;
  const AddEmployeeScreen({super.key, required this.idResto});

  @override
  State<AddEmployeeScreen> createState() => _AddEmployeeScreenState();
}

class _AddEmployeeScreenState extends State<AddEmployeeScreen> {
  int selectedIndex = -1;
  bool isGerant = false;
  bool isServer = false;
  bool isCookr = false;

  String post = '';
  DateTime _selectedDate = DateTime.now();
  TextStyle pickerTextStyle = const TextStyle(
      color: Color(0xFF101010), fontSize: 20, fontWeight: FontWeight.w600);

  late final TextEditingController _firstnameController;
  late final TextEditingController _lastnameController;
  late final TextEditingController _emailController;
  late final TextEditingController _dateController;
  late final TextEditingController _experienceiController;
  late final TextEditingController _salaireController;
  late final TextEditingController _refproController;
  late final TextEditingController _specialitecController;
  late final TextEditingController _experiencecController;
  List<String> _languages = [
    'English',
    'French',
    'Spanish',
    'German',
    'Italian'
  ];
  List<String> _selectedLanguages = [];
  String? _selectedValue = 'Oui';

  @override
  void initState() {
    _firstnameController = TextEditingController();
    _lastnameController = TextEditingController();
    _emailController = TextEditingController();
    _dateController = TextEditingController();
    _experienceiController = TextEditingController();
    _salaireController = TextEditingController();
    _specialitecController = TextEditingController();
    _experiencecController = TextEditingController();
    _refproController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: const Text('Ajouter un employée'),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(50),
              child: Container(
                  padding: const EdgeInsets.all(8.0),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                      color: AppColors.variantGray,
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = 0;
                              post = 'Gérant';
                              isGerant = true;
                              isServer = false;
                              isCookr = false;
                            });
                          },
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: selectedIndex == 0
                                  ? AppColors.primary
                                  : AppColors.skyBlue,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Gérant',
                              style: TextStyle(
                                  color: selectedIndex == 0
                                      ? AppColors.white
                                      : AppColors.primary),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = 1;
                              post = 'Serveur';
                              isGerant = false;
                              isServer = true;
                              isCookr = false;
                            });
                          },
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: selectedIndex == 1
                                  ? AppColors.primary
                                  : AppColors.skyBlue,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Serveur',
                              style: TextStyle(
                                  color: selectedIndex == 1
                                      ? AppColors.white
                                      : AppColors.primary),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = 2;
                              post = 'Cuisinier';
                              isGerant = false;
                              isServer = false;
                              isCookr = true;
                            });
                          },
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: selectedIndex == 2
                                  ? AppColors.primary
                                  : AppColors.skyBlue,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Cuisinier',
                              style: TextStyle(
                                  color: selectedIndex == 2
                                      ? AppColors.white
                                      : AppColors.primary),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )),
            )),
        body: SingleChildScrollView(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          selectedIndex != -1
              ? Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10.0, vertical: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Prénom'),
                      CustomTextField(controller: _firstnameController),
                      const SizedBox(
                        height: 10,
                      ),
                      const Text('Nom'),
                      CustomTextField(controller: _lastnameController),
                      const SizedBox(
                        height: 10,
                      ),
                      // Text('Adresse'),
                      // CustomTextField(controller: _adressController),
                      const SizedBox(
                        height: 10,
                      ),
                      const Text('Adresse mail'),
                      CustomTextField(controller: _emailController),
                      const SizedBox(
                        height: 10,
                      ),
                      const Text('Date d\'embauche'),
                      GestureDetector(
                        onTap: () {
                          _showDatePickerBottomSheet();
                        },
                        child: AbsorbPointer(
                          child: CustomTextField(
                            controller: _dateController,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 10,
                      ),
                      const Text('Salaire'),
                      CustomTextField(controller: _salaireController),
                      const SizedBox(
                        height: 10,
                      ),
                      isGerant == true
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Expérience dans l\'industrie'),
                                CustomTextField(
                                    controller: _experienceiController),
                                const SizedBox(
                                  height: 10,
                                ),
                              ],
                            )
                          : Container(),
                      isServer == true
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Références professionnels'),
                                CustomTextField(controller: _refproController),
                                const SizedBox(
                                  height: 10,
                                ),
                                const Text(
                                    'Formation en service à la clientèle'),
                                Row(
                                  children: [
                                    Expanded(
                                      child: RadioListTile<String>(
                                        title: const Text('Oui'),
                                        value: 'oui',
                                        groupValue: _selectedValue,
                                        onChanged: (value) {
                                          setState(() {
                                            _selectedValue = value;
                                          });
                                        },
                                      ),
                                    ),
                                    Expanded(
                                      child: RadioListTile<String>(
                                        title: const Text('Non'),
                                        value: 'non',
                                        groupValue: _selectedValue,
                                        onChanged: (value) {
                                          setState(() {
                                            _selectedValue = value;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                const Text('Niveau de langue'),
                                GestureDetector(
                                  onTap: _showLanguagePicker,
                                  child: AbsorbPointer(
                                    child: DropdownButtonFormField<String>(
                                      value: null,
                                      icon: null,
                                      hint: Text(_selectedLanguages.isEmpty
                                          ? 'Sélectionner les langues'
                                          : _selectedLanguages.join(', ')),
                                      onChanged:
                                          (_) {}, // Nous ne faisons rien ici car nous utilisons _showLanguagePicker()
                                      items: _selectedLanguages.map((language) {
                                        return DropdownMenuItem<String>(
                                          value: language,
                                          child: Text(language),
                                        );
                                      }).toList(),
                                      decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            borderSide: BorderSide.none),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          borderSide: const BorderSide(
                                            color: AppColors
                                                .primary, // Couleur des bordures lorsqu'il est cliqué
                                            width:
                                                1.5, // Épaisseur des bordures lorsqu'il est cliqué
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Container(),
                      isCookr
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Expérience culinaire'),
                                CustomTextField(
                                    controller: _specialitecController),
                                const SizedBox(
                                  height: 10,
                                ),
                                const Text('Spécialité culinaire'),
                                CustomTextField(
                                    controller: _experiencecController),
                                const SizedBox(
                                  height: 10,
                                ),
                              ],
                            )
                          : Container()
                    ],
                  ),
                )
              : Center(
                  child: Container(
                      alignment: Alignment.center,
                      height: MediaQuery.of(context).size.height - 225,
                      width: MediaQuery.of(context).size.width,
                      child: const Text('Veuillez sélectionner un role'))),
          SizedBox(
            height: 10,
          ),
          post == 'Gérant' || post == 'Cuisinier' || post == 'Serveur'
              ? ElevatedButton(
                  style: ButtonStyle(
                    minimumSize:
                        WidgetStateProperty.all<Size>(const Size(125, 50)),
                  ),
                  onPressed: () {
                    String? role;
                    var data;
                    if (post == 'Gérant') {
                      role = Role.manager.name;
                      data = ManagerModel(
                          id: const Uuid().v4().toString(),
                          firstname: _firstnameController.text.trim(),
                          lastname: _lastnameController.text.trim(),
                          date_embauche: _dateController.text.trim(),
                          salaire: double.parse(_salaireController.text.trim()),
                          experience:
                              int.parse(_experienceiController.text.trim()),
                          idUser: '',
                          idResto: widget.idResto,
                          status: '');
                    } else if (post == 'Cuisinier') {
                      role = Role.cuisinier.name;
                      data = CookModel(
                          id: const Uuid().v4().toString(),
                          firstname: _firstnameController.text.trim(),
                          lastname: _lastnameController.text.trim(),
                          date_embauche: _dateController.text.trim(),
                          salaire: double.parse(_salaireController.text.trim()),
                          experience: _experiencecController.text.trim(),
                          specialite_culinaire:
                              _specialitecController.text.trim(),
                          idUser: '',
                          idResto: widget.idResto,
                          status: '');
                    } else if (post == 'Serveur') {
                      role = Role.server.name;
                      data = ServerModel(
                          id: const Uuid().v4().toString(),
                          firstname: _firstnameController.text.trim(),
                          lastname: _lastnameController.text.trim(),
                          date_embauche: _dateController.text.trim(),
                          salaire: double.parse(_salaireController.text.trim()),
                          references_professionnels:
                              _refproController.text.toString(),
                          formation: _selectedValue == 'Oui' ? true : false,
                          idUser: '',
                          idResto: widget.idResto,
                          status: '');
                    }
                    var user = context.read<AuthCubit>().signUp(
                        email: _emailController.text.trim(),
                        password: '',
                        role: role.toString(),
                        fullname: '',
                        firstname: '',
                        lastname: null,
                        phone: '',
                        adress: null,
                        username: '',
                        manag: post == 'Gérant' ? data : null,
                        cook: post == 'Cusinier' ? data : null,
                        server: post == 'Serveur' ? data : null);
                    if (user != null) {
                      showTopSnackBar(
                        Overlay.of(context),
                        const CustomSnackBar.success(
                          message:
                              "Enregistrement  de l'employée éffectué avec succès",
                        ),
                      );
                      context.router.pop();
                    } else {
                      showTopSnackBar(
                        Overlay.of(context),
                        const CustomSnackBar.error(
                          message: 'Echec dans l\'enregistrement',
                        ),
                      );
                    }
                  },
                  child: const Text("Enregistrer"))
              : Container()
        ])));
  }

  void _showLanguagePicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Languages',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16.0),
              Expanded(
                child: ListView.builder(
                  itemCount: _languages.length,
                  itemBuilder: (context, index) {
                    final language = _languages[index];
                    final isSelected = _selectedLanguages.contains(language);
                    return CheckboxListTile(
                      title: Text(
                        language,
                        style: TextStyle(
                          color: isSelected
                              ? Theme.of(context).primaryColor
                              : Theme.of(context).textTheme.bodyLarge!.color,
                        ),
                      ),
                      value: isSelected,
                      onChanged: (value) {
                        setState(() {
                          if (value!) {
                            _selectedLanguages.add(language);
                          } else {
                            _selectedLanguages.remove(language);
                          }
                        });
                        Navigator.of(context)
                            .pop(); // Fermer le showModalBottomSheet après la sélection
                        _showLanguagePicker(); // Recharger le showModalBottomSheet
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDatePickerBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 500,
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(top: 10),
                padding: const EdgeInsets.all(4.0),
                width: 90,
                decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(20)),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Selectionner une date',
                style: pickerTextStyle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16.0),
              Expanded(
                child: CustomizableDatePickerWidget(
                  separatorWidget: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      ":",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  locale: DateTimePickerLocale.fr,
                  looping: true,
                  initialDate: _selectedDate,
                  dateFormat: "dd-MMM-yyyy",
                  pickerTheme: DateTimePickerTheme(
                    itemTextStyle: pickerTextStyle,
                    backgroundColor: const Color(0xFFEBEBEB),
                    itemHeight: 100,
                    pickerHeight: 300,
                    dividerTheme: const DatePickerDividerTheme(
                      dividerColor: AppColors.secondary,
                      thickness: 3,
                      height: 2,
                    ),
                  ),
                  onChange: (dateTime, selectedIndex) {
                    setState(() {
                      _selectedDate = dateTime;
                      _dateController.text =
                          _selectedDate.toString().split(' ')[0];
                    });
                  },
                ),
              ),
              const SizedBox(height: 10.0),
              AppButton(
                bgColor: AppColors.secondary,
                width: MediaQuery.of(context).size.width,
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'OK',
                  style: TextStyle(color: AppColors.white, fontSize: 14),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
