import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('TextField vs TextFormField')),
        body: const Padding(
          padding: EdgeInsets.all(20.0),
          child: EjemploDual(),
        ),
      ),
    );
  }
}

class EjemploDual extends StatefulWidget {
  const EjemploDual({super.key});

  @override
  State<EjemploDual> createState() => _EjemploDualState();
}

class _EjemploDualState extends State<EjemploDual> {
  
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          const Text('Búsqueda rápida (TextField)', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          TextField(
            onChanged: (valor) {
              print('Buscando: $valor'); 
            },
            decoration: const InputDecoration(
              hintText: 'Ej: Pizza, Sushi...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 40),

          const Text('Formulario de Registro (TextFormField)', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Form(
            key: _formKey, 
            child: Column(
              children: [
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Nombre de usuario'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, escribe un nombre';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // Validamos todos los campos del formulario a la vez
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('¡Datos válidos! Procesando...')),
                      );
                    }
                  },
                  child: const Text('Enviar Formulario'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}