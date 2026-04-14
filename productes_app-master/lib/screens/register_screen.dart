import 'package:flutter/material.dart';
import 'package:productes_app/providers/login_form_provider.dart';
import 'package:productes_app/widgets/auth_authentication.dart';
import 'package:productes_app/widgets/auth_background.dart';
import 'package:productes_app/widgets/card_container.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register user'),
      ),
      body: AuthBackground(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 250),
              CardContainer(
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Text('Register',
                        style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 30),
                    ChangeNotifierProvider(
                      create: (_) => LoginFormProvider(),
                      child: const _RegisterForm(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RegisterForm extends StatelessWidget {
  const _RegisterForm();

  @override
  Widget build(BuildContext context) {
    final form = Provider.of<LoginFormProvider>(context);
    final authService = AuthAuthentication();

    return Form(
      key: form.formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          // EMAIL
          TextFormField(
            autocorrect: false,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Correu electrònic',
              prefixIcon: Icon(Icons.alternate_email_outlined),
            ),
            onChanged: (value) => form.email = value,
            validator: (value) {
              String pattern =
                  r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';

              return RegExp(pattern).hasMatch(value ?? '')
                  ? null
                  : 'Email no válido';
            },
          ),

          const SizedBox(height: 30),

          // PASSWORD
          TextFormField(
            autocorrect: false,
            obscureText: true,
            keyboardType: TextInputType.visiblePassword,
            decoration: const InputDecoration(
              labelText: 'Contrasenya',
              prefixIcon: Icon(Icons.lock_outline),
            ),
            onChanged: (value) => form.password = value,
            validator: (value) {
              return (value != null && value.length >= 6)
                  ? null
                  : 'Mínimo 6 caràcters';
            },
          ),

          const SizedBox(height: 30),

          // BUTTON
          MaterialButton(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            disabledColor: Colors.grey,
            elevation: 0,
            color: Colors.deepPurple,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 80,
                vertical: 15,
              ),
              child: Text(
                form.isLoading ? 'Creando...' : 'Registrar',
                style: const TextStyle(color: Colors.white),
              ),
            ),
            onPressed: form.isLoading
                ? null
                : () async {
                    FocusScope.of(context).unfocus();

                    if (!form.isValidForm()) return;

                    form.isLoading = true;

                    try {
                      await authService.registerWithEmaiAndPass(
                        form.email,
                        form.password,
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Usuario creado correctamente'),
                        ),
                      );

                      Navigator.pop(context); // vuelve login
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error: $e')),
                      );
                    }

                    form.isLoading = false;
                  },
          ),
        ],
      ),
    );
  }
}
