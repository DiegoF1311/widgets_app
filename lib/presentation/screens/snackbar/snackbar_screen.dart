import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static const String name = 'snackbar_screen';

  const SnackbarScreen({super.key});

  void showCustomSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();

    final snackBar = SnackBar(
      content: const Text('Hola!, Soy un SnackBar...'),
      action: SnackBarAction(label: 'Ok!', onPressed: () {}),
      duration: const Duration(seconds: 2),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void openDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Estás seguro?'),
        content: const Text(
          'Eiusmod non tempor aliquip aliquip in sit cillum eu aliquip. Elit esse ea laborum eiusmod sint pariatur enim occaecat aliqua exercitation minim ea. Et exercitation incididunt id exercitation veniam eiusmod.',
        ),
        actions: [
          TextButton(onPressed: () => context.pop(), child: const Text('Cancelar')),
          FilledButton(onPressed: () => context.pop(), child: const Text('Aceptar')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Snackbars y Diálogos')),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: () {
                showAboutDialog(
                  context: context,
                  children: [
                    const Text(
                      "Incididunt ex dolor duis commodo elit. Eiusmod irure duis quis officia nulla ex irure adipisicing mollit quis. Quis est amet consequat et laboris enim. Aliqua elit ex irure dolor. Ad dolor dolor proident ut commodo tempor consequat sunt eiusmod eiusmod aute mollit mollit. Nisi commodo dolore sit tempor esse enim tempor amet.",
                    ),
                  ],
                );
              },
              child: const Text("Licencias Usadas"),
            ),

            FilledButton.tonal(
              onPressed: () {
                openDialog(context);
              },
              child: const Text("Mostrar Diálogo"),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showCustomSnackBar(context),
        label: const Text('Mostrar SnackBar'),
        icon: Icon(Icons.remove_red_eye_outlined),
      ),
    );
  }
}
