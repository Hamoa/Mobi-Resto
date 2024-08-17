import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geres/auth/data/models/client_model.dart';
import 'package:geres/auth/data/models/role.dart';
import 'package:geres/routes/app_router.dart';
import 'package:geres/shared/widgets/app_button.dart';
import '../../shared/locator.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/widgets/app_snackbar.dart';
import '../../shared/widgets/custom_textfield.dart';
import '../data/models/proprio_model.dart';
import '../data/repository/auth_repository.dart';
import '../logic/cubit/auth_cubit.dart';
import '../logic/cubit/auth_state.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  ProprioModel? pro;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) async {
          if (state is AuthFailure) {
            AppSnackBar.showError(
              message: "${state.message}",
              context: context,
            );
          }

          if (state is AuthSuccess) {
            if (state.user.role == Role.client.name) {
              ClientModel? cli =
                  await getIt.get<AuthRepository>().getClientById(state.user);
              print(cli.toString());
              context.router.push(
                HomeRoute(user: cli),
              );
            } else if (state.user.role == Role.proprietaire.name) {
              ProprioModel? pro =
                  await getIt.get<AuthRepository>().getProprioById(state.user);
              print(pro);
              context.router.push(
                TablebordRoute(user: pro),
              );
            }
          }
        },
        builder: (context, state) {
          // if (state is AuthLoading) {
          //   return Center(
          //     child: CupertinoActivityIndicator(animating: true),
          //   );
          // }
          return Form(
            key: _formKey,
            child: Container(
                padding: const EdgeInsets.all(15.0),
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/images/bg_login.png"),
                        fit: BoxFit.cover)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Salut',
                      style: TextStyle(fontSize: 40),
                    ),
                    const Text(
                      'Connectez-vous à votre compte',
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        CustomTextField(
                          controller: _emailController,
                          hintText: 'Adresse mail',
                          prefixIcon: Icons.person,
                        ),
                        SizedBox(
                            height: MediaQuery.of(context).size.height * 0.04),
                        CustomTextField(
                          controller: _passwordController,
                          hintText: 'Mot de passe',
                          prefixIcon: Icons.password,
                          suffixIcon: Icons.remove_red_eye,
                        ),
                        TextButton(
                            onPressed: () {},
                            child: const Text('Mot de passe oublié ?')),
                        SizedBox(
                            height: MediaQuery.of(context).size.height * 0.04),
                        AppButton(
                          child: state is AuthLoading
                              ? Container()
                              : const Text(
                                  'Connexion',
                                  style: TextStyle(
                                      color: AppColors.white, fontSize: 18),
                                ),
                          width: double.infinity,
                          onPressed: () {
                            var user = context.read<AuthCubit>().signIn(
                                email: _emailController.text,
                                password: _passwordController.text);
                          },
                          loading: state is AuthLoading ? true : false,
                          loadingColor: AppColors.white,
                          bgColor: AppColors.primary,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('Vous n\'avez pas de compte ?'),
                            TextButton(
                                onPressed: () {
                                  showBottomSheet(context);
                                },
                                child: const Text('Créeez en un'))
                          ],
                        )
                      ],
                    )
                  ],
                )),
          );
        },
      ),
    );
  }

  void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: [
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(4.0),
                  width: 120,
                  decoration: BoxDecoration(
                      color: Colors.blueGrey,
                      borderRadius: BorderRadius.circular(20)),
                ),
                const SizedBox(
                  height: 50,
                ),
                const Center(
                  child: Text(
                    "Etes-vous un ",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(
                  height: 25,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.router
                            .push(RegisterRoute(role: Role.proprietaire.name));
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CircleAvatar(
                            radius: MediaQuery.of(context).size.width / 12,
                            child: const Icon(Icons.person),
                          ),
                          const Text("Propriétaire de restaurant",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                              ))
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    GestureDetector(
                      onTap: () {
                        context.router
                            .push(RegisterRoute(role: Role.client.name));
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CircleAvatar(
                            radius: MediaQuery.of(context).size.width / 12,
                            child: const Icon(Icons.person),
                          ),
                          const Text("Utilisateur simple",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                              ))
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          );
        });
  }
}
