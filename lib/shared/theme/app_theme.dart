import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static light() {
    return ThemeData(
        // Define the default brightness and colors.
        // brightness: Brightness.light,
        // primaryColor: AppColors.primary,
        // primarySwatch: AppColors.createMaterialColor(AppColors.primary),
        // useMaterial3: true,
        // Define the default font family.
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: AppColors.white,
        inputDecorationTheme: InputDecorationTheme(
          isDense: true,
          hintStyle: const TextStyle(
            color: Color.fromARGB(
                255, 205, 205, 205), // Couleur du texte du hintText
            fontStyle: FontStyle.normal, // Style du texte du hintText
          ),
          fillColor: Colors.grey[100],
          filled: true,
          border: const OutlineInputBorder(),
        ),
        appBarTheme: const AppBarTheme(
          color: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.black),
          actionsIconTheme: IconThemeData(
            color: AppColors.white,
          ),
          titleTextStyle: TextStyle(color: AppColors.black, fontSize: 20),
          //centerTitle: true,
          //backgroundColor: ThemeData.light().scaffoldBackgroundColor,
        ),
        // colorScheme: ColorScheme.fromSeed(
        //   seedColor: AppColors.primary,
        // ),
        // textTheme: const TextTheme(
        //   bodyMedium: TextStyle(fontSize: 15),
        // ),
        buttonTheme: ButtonThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all<Color>(
                AppColors.primary), // Couleur de fond du bouton
            foregroundColor: WidgetStateProperty.all<Color>(
                AppColors.white), // Couleur du texte du bouton
            // Autres propriétés de style du bouton...
          ),
        ),
        // Define the default
        //`TextTheme`. Use this to specify the default
        // text styling for headlines, titles, bodies of text, and more.
        // textTheme: const TextTheme(

        // ),

        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            foregroundColor: WidgetStateProperty.all<Color>(
                AppColors.primary), // Couleur du texte du bouton
            // backgroundColor: MaterialStateProperty.all<Color>(
            // Colors.orange), Couleur de fond du bouton
            // Autres propriétés de style du bouton...
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: AppColors.secondary,
            foregroundColor: AppColors.white));
  }

  static dark() {
    return ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: AppColors.blackBlue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
        ));
  }
}
