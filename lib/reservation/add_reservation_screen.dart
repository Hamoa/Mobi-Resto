import 'package:customizable_datetime_picker/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geres/reservation/logic/reservation_bloc.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';
import 'package:uuid/uuid.dart';
import '../admin/restaurant/data/restaurant_model.dart';
import '../main.dart';
import '../shared/locator.dart';
import '../shared/theme/app_colors.dart';
import '../shared/widgets/app_button.dart';
import '../shared/widgets/custom_textfield.dart';
import 'data/reservation_model.dart';

class AddReservationWidget extends StatefulWidget {
  final idClient;
  const AddReservationWidget({super.key, required this.idClient});

  @override
  State<AddReservationWidget> createState() => _AddReservationWidgetState();
}

class _AddReservationWidgetState extends State<AddReservationWidget> {
  int counter = 0;
  List<RestaurantModel> _restaurants = [];
  DateTime _selectedDate = DateTime.now();
  DateTime _selectedTime = DateTime.now();
  TextStyle pickerTextStyle = const TextStyle(
      color: Color(0xFF101010), fontSize: 20, fontWeight: FontWeight.w600);

  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _refController = TextEditingController();

  void increment() {
    setState(() {
      counter++;
    });
  }

  void decrement() {
    if (counter > 0) {
      setState(() {
        counter--;
      });
    }
  }

  resetFields() {
    _dateController.clear();
    _timeController.clear();
    _refController.clear();
    _dateController.clear();
    counter = 0;
  }

  List<String> _restaurantNames = [];
  String? _selectedRestaurant;

  @override
  void initState() {
    super.initState();
    _fetchRestaurantNames();
  }

  Future<void> _fetchRestaurantNames() async {
    try {
      final response = await supabase
          .from('restaurants')
          .select('restaurant_name')
          .order('restaurant_name', ascending: true);

      if (response != null) {
        setState(() {
          _restaurantNames = (response as List<dynamic>)
              .map((item) => item['restaurant_name'] as String)
              .toList();
        });
      } else {
        print('Failed to fetch restaurant names:');
      }
    } catch (error) {
      print('Error fetching restaurant names: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: BlocBuilder<ReservationBloc, ReservationState>(
        builder: (context, state) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  focusColor: AppColors.primary,
                  isDense: true,
                  fillColor: Colors.grey[100],
                  filled: true,
                  contentPadding: const EdgeInsets.all(8.0),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppColors
                          .primary, // Couleur des bordures lorsqu'il est cliqué
                      width: 1.5, // Épaisseur des bordures lorsqu'il est cliqué
                    ),
                  ),
                ),
                value: _selectedRestaurant,
                hint: Text('Select a restaurant'),
                items: _restaurantNames.map((name) {
                  return DropdownMenuItem<String>(
                    value: name,
                    child: Text(name),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedRestaurant = value;
                  });
                },
              ),
              const SizedBox(
                height: 15,
              ),
              const Text('Sélectionner la date de réservation',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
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
                height: 15,
              ),
              const Text('Sélectionner l\'heure de réservation',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              GestureDetector(
                onTap: () {
                  _showTimePickerBottomSheet();
                },
                child: AbsorbPointer(
                  child: CustomTextField(
                    controller: _timeController,
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Text('Références'),
              CustomTextField(
                controller: _refController,
                isDrescribleField: true,
              ),
              const SizedBox(
                height: 15,
              ),
              Text('Nombre de personnes : ${counter}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500)),
              Row(children: [
                IconButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                          AppColors.red), // Couleur de fond du bouton
                      foregroundColor:
                          WidgetStateProperty.all<Color>(AppColors.white),
                    ),
                    icon: const Icon(Icons.remove),
                    onPressed: () {
                      decrement();
                    }),
                IconButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                          AppColors.lightGreen), // Couleur de fond du bouton
                      foregroundColor:
                          WidgetStateProperty.all<Color>(AppColors.white),
                    ),
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      increment();
                    })
              ]),
              SizedBox(
                height: 10,
              ),
              AppButton(
                onPressed: () async {
                  print(_dateController.text +
                      "" +
                      _timeController.text +
                      "" +
                      counter.toString());
                  var uuid = const Uuid().v4();
                  var bloc = getIt.get<ReservationBloc>();
                  bloc.add(AddReservationRequest(
                    res: ReservationModel(
                        id: uuid.toString(),
                        nomRestaurant: _selectedRestaurant.toString(),
                        date: _dateController.text,
                        heure: _timeController.text,
                        nbrePersonnes: counter,
                        status: 'En cours',
                        references: _refController.text.trim(),
                        idClient: widget.idClient),
                  ));
                  bloc.stream.listen((state) {
                    if (state is ReservationSuccess) {
                      showTopSnackBar(
                        Overlay.of(context),
                        const CustomSnackBar.success(
                          message: "Réservation éffectuée avec succès !!!",
                        ),
                      );
                      resetFields();
                    }
                    if (state is ReservationFailure) {
                      showTopSnackBar(
                        Overlay.of(context),
                        const CustomSnackBar.error(
                          message: 'Echec de la réservation',
                        ),
                      );
                      resetFields();
                    }
                  });
                },
                width: double.infinity,
                bgColor: AppColors.secondary,
                child: const Text(
                  'Soumettre',
                  style: TextStyle(
                      color: AppColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ],
          );
        },
      ),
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
                height: 15,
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
              const Text('Préférences spéciales',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              CustomTextField(
                controller: _refController,
                isDrescribleField: true,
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

  void _showTimePickerBottomSheet() {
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
                height: 15,
              ),
              Text(
                'Selectionner une heure',
                style: pickerTextStyle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16.0),
              Expanded(
                child: CustomizableTimePickerWidget(
                    locale: DateTimePickerLocale.jp,
                    looping: true,
                    initialTime: _selectedTime,
                    timeFormat: "HH:mm",
                    pickerTheme: const DateTimePickerTheme(
                        itemTextStyle: TextStyle(
                            color: Color(0xFF101010),
                            fontSize: 20,
                            fontWeight: FontWeight.w600),
                        backgroundColor: Color(0xFFEBEBEB),
                        itemHeight: 80,
                        pickerHeight: 300,
                        dividerTheme: DatePickerDividerTheme(
                            dividerColor: Color(0xFF00A962),
                            thickness: 3,
                            height: 2)),
                    onChange: (dateTime, selectedIndex) {
                      setState(() {
                        _selectedTime = DateTime(
                          _selectedTime.year,
                          _selectedTime.month,
                          _selectedTime.day,
                          _selectedTime.hour,
                          _selectedTime.minute,
                        );
                        _timeController.text =
                            TimeOfDay.fromDateTime(_selectedTime).format(
                                context); // Mettre à jour l'heure affichée
                      });
                    }),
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
