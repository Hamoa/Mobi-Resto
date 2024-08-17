import 'package:flutter/material.dart';
import 'package:geres/client/drawer_widget.dart';

import '../auth/data/models/client_model.dart';

class ProfileScreen extends StatefulWidget {
  final ClientModel? cli;
  const ProfileScreen({super.key, required this.cli});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //leading: ,
        // leading: IconButton(
        //     onPressed: () {},
        //     icon: Icon(
        //       Icons.keyboard_arrow_left,
        //       size: 30,
        //     )),
        title: const Text(
          'Mon profile',
          style: TextStyle(fontSize: 18),
        ),
        titleSpacing: 0.2,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          image: const DecorationImage(
                              image: AssetImage("assets/images/onbook.png"))),
                    ),
                  ),
                  Positioned(
                    left: MediaQuery.of(context).size.height * .29,
                    top: MediaQuery.of(context).size.height * .12,
                    child: Container(
                      child: IconButton(
                        style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all<Color>(
                                Colors.lightBlue)),
                        onPressed: () {},
                        icon: const Icon(
                          Icons.mode_edit,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                child: Text(
                  '${widget.cli!.lastname} ${widget.cli?.firstname}',
                  style: const TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(2.0),
                        decoration: const BoxDecoration(
                            border: Border(
                                right: BorderSide(
                                  color: Colors.grey,
                                ),
                                left: BorderSide(
                                  color: Colors.grey,
                                ))),
                        child: const Column(
                          children: [
                            Text("8"),
                            Text(
                              "réservation",
                              textAlign: TextAlign.center,
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(2.0),
                        decoration: const BoxDecoration(
                            border: Border(
                          right: BorderSide(color: Colors.grey),
                        )),
                        child: const Column(
                          children: [
                            Text("4"),
                            Text(
                              "Plats favoris",
                              textAlign: TextAlign.center,
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                            border:
                                Border(right: BorderSide(color: Colors.grey))),
                        child: const Column(
                          children: [
                            Text("144"),
                            Text(
                              "Resto favoris",
                              textAlign: TextAlign.center,
                            )
                          ],
                        ),
                      ),
                    ),
                    // Expanded(
                    //   child: Container(
                    //     decoration: const BoxDecoration(
                    //         border:
                    //             Border(right: BorderSide(color: Colors.grey))),
                    //     child: const Column(
                    //       children: [
                    //         Text("144"),
                    //         Text(
                    //           "Personnes invités",
                    //           textAlign: TextAlign.center,
                    //         )
                    //       ],
                    //     ),
                    //   ),
                    // )
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Title(
                        color: Colors.black,
                        child: const Text(
                          "Amis",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        )),
                    Container(
                      margin: const EdgeInsets.only(top: 10),
                      padding: const EdgeInsets.only(
                          left: 0, right: 0, top: 18, bottom: 18),
                      decoration: BoxDecoration(
                          border: Border.all(
                              width: 2, color: const Color(0xfff3f3f3)),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8))),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Center(
                              child: Column(
                                children: [
                                  Text(
                                    "Inviter des amis",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "Partager le lien à des amis",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Icon(
                                    Icons.add_circle,
                                    size: 40,
                                    color: Color(0xff6c89ff),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Title(
                        color: Colors.black,
                        child: const Text(
                          "Noter Geres",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        )),
                    Container(
                      margin: const EdgeInsets.only(top: 10),
                      padding: const EdgeInsets.only(
                          left: 0, right: 0, top: 18, bottom: 18),
                      decoration: BoxDecoration(
                          border: Border.all(
                              width: 2, color: const Color(0xfff3f3f3)),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const TextField(
                            showCursor: true,
                            maxLines: 5,
                            decoration: InputDecoration(
                                hintText: 'Entrez une note',
                                hintStyle: TextStyle(color: Colors.grey),
                                contentPadding: EdgeInsets.all(10.0)),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          ElevatedButton(
                              onPressed: () {}, child: const Text('Envoyer'))
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      drawer: DrawerWidget(
        idClient: widget.cli!.id,
      ),
    );
  }
}
