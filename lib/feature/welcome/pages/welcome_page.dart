import 'package:flutter/material.dart';
import 'package:whatsapp_messenger/common/extension/custome_theme_extension.dart';
import '../../../common/widgets/custom_elevated_button.dart';
import '../widgets/languaje_button.dart';
import '../widgets/privacy_and_terms.dart';

//pantalla que verá el usuario cuando abra la aplicación por primera vez.

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //estamos utilizando Scaffold para establecer el fondo y el contenido de nuestra pantalla de bienvenida.
      body: Column(
        children: [
          //permite agregar varios widgets dentro de un widget que admite múltiples hijos.
          Expanded(
            child: Align(
              //widget hijo
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 10,
                ),
                child: Image.asset(
                  'assets/images/circle.png',
                  color: context.theme.circleImageColor,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: Column(
              children: [
                const Text(
                  'Welcome to WhatsApp',
                  style: TextStyle(
                    fontSize: 22, //controla el grosor
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const PrivacyAndTerms(), //se llama a PrivacyAndTerms en lugar de scribir
                CustomElevatedButton(
                    onPressed: () {}, text: 'AGREE AND CONTINUE'),
                const SizedBox(height: 50),
                const LanguageButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
