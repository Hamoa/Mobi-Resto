import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geres/shared/widgets/app_button.dart';
import 'package:geres/shared/widgets/custom_textfield.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';
import '../../routes/app_router.dart';
import '../../shared/theme/app_colors.dart';
import '../data/models/role.dart';
import '../logic/cubit/auth_cubit.dart';
import 'package:geres/shared/widgets/app_snackbar.dart';
import 'package:intl_phone_number_field/intl_phone_number_field.dart';

import '../logic/cubit/auth_state.dart';

@RoutePage()
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key, required this.role}) : super(key: key);

  final role;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController _firstname;
  late TextEditingController _lastname;
  late TextEditingController _email;
  late TextEditingController _password;
  late TextEditingController _phone;
  late TextEditingController _address;
  late TextEditingController _username;

  @override
  void initState() {
    _firstname = TextEditingController();
    _lastname = TextEditingController();
    _email = TextEditingController();
    _password = TextEditingController();
    _phone = TextEditingController();
    _address = TextEditingController();
    _username = TextEditingController();
    super.initState();
    print(widget.role);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: widget.role == Role.client.name
              ? Text('Je suis un utilisateur')
              : Text('Je suis un propriétaire de resto'),
        ),
        body: BlocConsumer<AuthCubit, AuthState>(listener: (context, state) {
          if (state is AuthFailure) {
            print(state.message);
            AppSnackBar.showError(
              message: "${state.message}",
              context: context,
            );
          }

          if (state is AuthSuccess) {
            context.router.pushAndPopUntil(
              const LoginRoute(),
              predicate: (route) => false,
            );
          }
        }, builder: (context, state) {
          if (state is AuthLoading) {
            return const Center(
              child: CupertinoActivityIndicator(animating: true),
            );
          }

          if (widget.role == Role.client.name) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Form(
                    child: Container(
                  padding: const EdgeInsets.all(15.0),
                  decoration: const BoxDecoration(
                      // image: DecorationImage(
                      //     image: AssetImage("assets/images/bg_login.png"),
                      //     fit: BoxFit.cover)
                      ),
                  child: Column(
                    children: [
                      const Text(
                        'Salut',
                        style: TextStyle(fontSize: 40),
                      ),
                      const Text(
                        'Veuillez créer votre compte',
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Adresse mail'),
                          CustomTextField(controller: _email),
                          const SizedBox(
                            height: 10,
                          ),
                          Text('Mot de passe'),
                          CustomTextField(controller: _password),
                          const SizedBox(
                            height: 10,
                          ),
                          Text('Prenom'),
                          CustomTextField(controller: _firstname),
                          const SizedBox(
                            height: 10,
                          ),
                          Text('Nom'),
                          CustomTextField(controller: _lastname),
                          const SizedBox(
                            height: 10,
                          ),
                          Text('Téléphone'),
                          InternationalPhoneNumberInput(
                            height: 55,
                            controller: _phone,
                            inputFormatters: const [],
                            formatter: MaskedInputFormatter('### ### ## ##'),
                            initCountry: CountryCodeModel(
                                name: "United States",
                                dial_code: "+1",
                                code: "US"),
                            betweenPadding: 2,
                            onInputChanged: (phone) {
                              print(phone.code);
                              print(phone.dial_code);
                              print(phone.number);
                              print(phone.rawFullNumber);
                              print(phone.rawNumber);
                              print(phone.rawDialCode);
                            },
                            //loadFromJson: loadFromJson,
                            dialogConfig: DialogConfig(
                              backgroundColor: const Color(0xFF444448),
                              searchBoxBackgroundColor: const Color(0xFF56565a),
                              searchBoxIconColor: const Color(0xFFFAFAFA),
                              countryItemHeight: 55,
                              topBarColor: const Color(0xFF1B1C24),
                              selectedItemColor: const Color(0xFF56565a),
                              selectedIcon: Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Image.asset(
                                  "assets/check.png",
                                  width: 20,
                                  fit: BoxFit.fitWidth,
                                ),
                              ),
                              textStyle: TextStyle(
                                  color:
                                      const Color(0xFFFAFAFA).withOpacity(0.7),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                              searchBoxTextStyle: TextStyle(
                                  color:
                                      const Color(0xFFFAFAFA).withOpacity(0.7),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                              titleStyle: const TextStyle(
                                  color: Color(0xFFFAFAFA),
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700),
                              searchBoxHintStyle: TextStyle(
                                  color:
                                      const Color(0xFFFAFAFA).withOpacity(0.7),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                            ),
                            countryConfig: CountryConfig(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 2, color: const Color(0xFF3f4046)),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                noFlag: false,
                                textStyle: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600)),
                            validator: (number) {
                              if (number.number.isEmpty) {
                                return "The phone number cannot be left emptyssss";
                              }
                              return null;
                            },
                            phoneConfig: PhoneConfig(
                              focusedColor: const Color(0xFF6D59BD),
                              enabledColor: const Color(0xFF6D59BD),
                              errorColor: const Color(0xFFFF5494),
                              labelStyle: null,
                              labelText: null,
                              floatingLabelStyle: null,
                              focusNode: null,
                              radius: 8,
                              hintText: "Phone Number",
                              borderWidth: 2,
                              backgroundColor: Colors.transparent,
                              decoration: null,
                              popUpErrorText: true,
                              autoFocus: false,
                              showCursor: false,
                              textInputAction: TextInputAction.done,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              errorTextMaxLength: 2,
                              errorPadding: const EdgeInsets.only(top: 14),
                              errorStyle: const TextStyle(
                                  color: Color(0xFFFF5494),
                                  fontSize: 12,
                                  height: 1),
                              textStyle: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400),
                              hintStyle: TextStyle(
                                  color: Colors.black.withOpacity(0.5),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                )),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
                  child: AppButton(
                      bgColor: AppColors.primary,
                      width: double.infinity,
                      child: const Text(
                        "S'inscrire",
                        style: TextStyle(color: AppColors.white),
                      ),
                      onPressed: () {
                        var user = context.read<AuthCubit>().signUp(
                              email: _email.text,
                              password: _password.text,
                              role: widget.role,
                              firstname: _firstname.text,
                              lastname: _lastname.text,
                              phone: _phone.text,
                              fullname: null,
                              adress: null,
                              username: null,
                              manag: null,
                              cook: null,
                              server: null,
                            );
                        if (user != null) {
                          showTopSnackBar(
                            Overlay.of(context),
                            const CustomSnackBar.success(
                              message: "Enregistrement éffectué avec succès",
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
                        context.router.pop();
                      }),
                )
              ],
            );
          } else if (widget.role == Role.proprietaire.name) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Form(
                    child: Container(
                  padding: const EdgeInsets.all(15.0),
                  decoration: const BoxDecoration(
                      // image: DecorationImage(
                      //     image: AssetImage("assets/images/bg_login.png"),
                      //     fit: BoxFit.cover)
                      ),
                  child: Column(
                    children: [
                      const Text(
                        'Salut',
                        style: TextStyle(fontSize: 40),
                      ),
                      const Text(
                        'Veuillez créer votre compte',
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Adresse mail'),
                          CustomTextField(controller: _email),
                          const SizedBox(
                            height: 10,
                          ),
                          Text('Mot de passe'),
                          CustomTextField(controller: _password),
                          const SizedBox(
                            height: 10,
                          ),
                          Text('Prenom'),
                          CustomTextField(controller: _firstname),
                          const SizedBox(
                            height: 10,
                          ),
                          Text('Nom'),
                          CustomTextField(controller: _lastname),
                          const SizedBox(
                            height: 10,
                          ),
                          Text('Adresse'),
                          CustomTextField(controller: _address),
                          const SizedBox(
                            height: 10,
                          ),
                          Text('Nom d\'utilisateur'),
                          CustomTextField(controller: _username),
                          const SizedBox(
                            height: 10,
                          ),
                          Text('Téléphone'),
                          InternationalPhoneNumberInput(
                            height: 55,
                            controller: _phone,
                            inputFormatters: const [],
                            formatter: MaskedInputFormatter('### ### ## ##'),
                            initCountry: CountryCodeModel(
                                name: "United States",
                                dial_code: "+1",
                                code: "US"),
                            betweenPadding: 2,
                            onInputChanged: (phone) {
                              print(phone.code);
                              print(phone.dial_code);
                              print(phone.number);
                              print(phone.rawFullNumber);
                              print(phone.rawNumber);
                              print(phone.rawDialCode);
                            },
                            //loadFromJson: loadFromJson,
                            dialogConfig: DialogConfig(
                              backgroundColor: const Color(0xFF444448),
                              searchBoxBackgroundColor: const Color(0xFF56565a),
                              searchBoxIconColor: const Color(0xFFFAFAFA),
                              countryItemHeight: 55,
                              topBarColor: const Color(0xFF1B1C24),
                              selectedItemColor: const Color(0xFF56565a),
                              selectedIcon: Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Image.asset(
                                  "assets/check.png",
                                  width: 20,
                                  fit: BoxFit.fitWidth,
                                ),
                              ),
                              textStyle: TextStyle(
                                  color:
                                      const Color(0xFFFAFAFA).withOpacity(0.7),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                              searchBoxTextStyle: TextStyle(
                                  color:
                                      const Color(0xFFFAFAFA).withOpacity(0.7),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                              titleStyle: const TextStyle(
                                  color: Color(0xFFFAFAFA),
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700),
                              searchBoxHintStyle: TextStyle(
                                  color:
                                      const Color(0xFFFAFAFA).withOpacity(0.7),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                            ),
                            countryConfig: CountryConfig(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 2, color: const Color(0xFF3f4046)),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                noFlag: false,
                                textStyle: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600)),
                            validator: (number) {
                              if (number.number.isEmpty) {
                                return "The phone number cannot be left emptyssss";
                              }
                              return null;
                            },
                            phoneConfig: PhoneConfig(
                              focusedColor: const Color(0xFF6D59BD),
                              enabledColor: const Color(0xFF6D59BD),
                              errorColor: const Color(0xFFFF5494),
                              labelStyle: null,
                              labelText: null,
                              floatingLabelStyle: null,
                              focusNode: null,
                              radius: 8,
                              hintText: "Phone Number",
                              borderWidth: 2,
                              backgroundColor: Colors.transparent,
                              decoration: null,
                              popUpErrorText: true,
                              autoFocus: false,
                              showCursor: false,
                              textInputAction: TextInputAction.done,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              errorTextMaxLength: 2,
                              errorPadding: const EdgeInsets.only(top: 14),
                              errorStyle: const TextStyle(
                                  color: Color(0xFFFF5494),
                                  fontSize: 12,
                                  height: 1),
                              textStyle: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400),
                              hintStyle: TextStyle(
                                  color: Colors.black.withOpacity(0.5),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                )),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
                  child: AppButton(
                      width: double.infinity,
                      bgColor: AppColors.primary,
                      child: const Text(
                        "S'inscrire",
                        style: TextStyle(color: AppColors.white),
                      ),
                      onPressed: () {
                        var user = context.read<AuthCubit>().signUp(
                            email: _email.text,
                            password: _password.text,
                            role: widget.role,
                            fullname: _firstname.text + _lastname.text,
                            firstname: null,
                            lastname: null,
                            phone: _phone.text,
                            adress: null,
                            username: _username.text,
                            manag: null,
                            cook: null,
                            server: null);
                        if (user != null) {
                          showTopSnackBar(
                            Overlay.of(context),
                            const CustomSnackBar.success(
                              message: "Enregistrement éffectué avec succès",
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
                        context.router.pop();
                      }),
                )
              ],
            );
          }
          return Container();
        }));
  }

  //}
}
