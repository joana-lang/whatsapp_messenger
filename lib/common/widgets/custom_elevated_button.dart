import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  //propiedades que tendrá nuestro botón personalizado.
  final double? buttonWidht;
  final VoidCallback
      onPressed; //VoidCallback: representa una función sin parámetros y sin valor de retorno.
  final String text;

//constructor de la clase reiir valores
  const CustomElevatedButton({
    super.key, //Recibe y pasa la clave al constructor de la clase padre.
    this.buttonWidht,
    required this.onPressed,
    required this.text,
  });

//construir la interfaz gráfica del botón.
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      width: buttonWidht ?? MediaQuery.of(context).size.width - 100,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}
