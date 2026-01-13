import 'package:flutter/material.dart';

/** Validación reactiva: es un enfoque de diseño donde el feedback de validez de un campo ocurre de manera automatica o inmediata mientras el usuario interactua. A diferencia de la validación tradicional que solo ocurre cuando se oprime el botón Enviar.
  Características:
    - Feedback instantaneo: cuando el ususario ve el mensaje de error o exito de nuestro formulario tan pronto como deja de escribir o sale del campo, a eso se le llama perder el foco. Por ejemplo cunado pasamos un campo sin llenarlo y nos sale en rojo ese campo para avisarnos que falta algo o que hay un error.
    - Revalidación automática: si el estado de un campo cambia y este afecta la valides de otro campo, el segundo campo se revalida sin intervención directa. Por ejemplo si tenemos un formulario con un campo contraseña y el campo cambia, se revalida automaticamente para ver si aun coincide.
    - Habilitación condicional: cuando tenemos botones de acción como guardar o enviar que se habilitan o deshabilitan en tiempo real basandose en la validez del formulario completo. Por ejemplo, ponemos la condicion de que se active el botón de enviar cuando todos los campos esten llenos.
    - Separación de intereses: es la lógica de validación que se separa de la vista y se utiliza un patrón que es Validator para retornar un mensaje de error.

    Practica de crear formularios en flutter, que son inteligentes y adaptables y que utilice la potencia de los sistemas de estados de flutter.
*/

class RegistrationFormScreen extends StatefulWidget {
  const RegistrationFormScreen({super.key});

  @override
  State<RegistrationFormScreen> createState() => _RegistrationFormScreenState();
}

class _RegistrationFormScreenState extends State<RegistrationFormScreen> {
  final _formKey =
      GlobalKey<
        FormState
      >(); // Uso de una clave global para controlar el formulario
  final _isFormValidNotifier = ValueNotifier<bool>(
    false,
  ); // Notificador o controlador para el estado de validez del botón
  final TextEditingController _emailController =
      TextEditingController(); // Controlador de texto para el campo de email
  final TextEditingController _passwordController =
      TextEditingController(); // Controlador de texto para el campo de contraseña

  @override
  void dispose() {
    _isFormValidNotifier.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      // Verifica si el campo está vacío
      return 'El email es obligatorio';
    }
    const pattern =
        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$'; // Patrón regex para validar el formato del email
    final regExp = RegExp(pattern);
    if (!regExp.hasMatch(value)) {
      return 'Formato de email incorrecto';
    }
    return null; // Retorna null si el email es válido
  }

  String? _validatePassword(String? value) {
    if (value == null || value.length < 8) {
      return 'La contraseña debe tener al menos 8 caracteres';
    }
    return null; // Retorna null si la contraseña es válida
  }

  void _checkFormValidity() {
    final isValid =
        _formKey.currentState?.validate() ??
        false; // Verifica la validez del formulario
  }

  void _submitForm() {
    if (_isFormValidNotifier.value) {
      // Verifica si el formulario es válido antes de enviarlo
      debugPrint(
        'Email: ${_emailController.text}',
      ); // Debug print para indicar que el formulario se ha enviado. Este mensaje aparece en la consola de depuración.
      debugPrint('Contraseña: ${_passwordController.text}');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Formulario enviado con éxito')),
      ); // Muestra un mensaje de éxito al usuario
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulario de Registro')),
      body: Padding(
        padding: const EdgeInsets.all(
          16.0,
        ), // Agrega un padding alrededor del formulario
        child: Form(
          key: _formKey, // Asocia la clave global al formulario
          autovalidateMode: AutovalidateMode
              .onUserInteraction, // Habilita la validación reactiva
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: _validateEmail,
                onChanged: (_) => _checkFormValidity(),
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Contraseña',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: _validatePassword,
                onChanged: (_) => _checkFormValidity(),
              ),
              const SizedBox(height: 30.0),
              ValueListenableBuilder<bool>(
                valueListenable: _isFormValidNotifier,
                builder: (context, isValid, child) {
                  return ElevatedButton(
                    onPressed: isValid
                        ? _submitForm
                        : null, // Habilita o deshabilita el botón según la validez del formulario
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                    ),
                    child: const Text(
                      'Registrarse',
                      style: TextStyle(fontSize: 18.0),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
