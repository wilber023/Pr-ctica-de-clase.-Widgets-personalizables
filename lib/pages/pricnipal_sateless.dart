import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/card_info_molecule.dart';
import '../widgets/input_field_molecule.dart';
import '../providers/data_provider.dart';

class PrincipalStateless extends StatelessWidget {
  const PrincipalStateless({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contar y Decrementar'),
        
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Consumer<DataProvider>(
              builder: (context, provider, child) {
                return CardMolecule(
                  title: 'Contador: ${provider.contador}',
                  subtitle: 'Nombre: ${provider.nombre.isEmpty ? ' ' : provider.nombre}',
                  
                  onTap: () {  
                 ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: const Color.fromARGB(255, 124, 228, 216),
                      content: const Text('Has pulsado la tarjeta crack :)', style: TextStyle(color: Color.fromARGB(255, 102, 97, 97)),
                      
                    ),
                    ),
                  );
                  },
                );
              },
            ),
            
            const SizedBox(height: 20),
          
            Consumer<DataProvider>(
              builder: (context, provider, child) {
                return InputMolecule(
                  label: 'Tu nombre',
                  value: provider.nombre,
                  onChanged: (value) => provider.cambiarNombre(value),
                );
              },
            ),
            
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => context.read<DataProvider>().incrementar(),
                  child: const Text('Incrementar'),
                ),
                ElevatedButton(
                  onPressed: () => context.read<DataProvider>().decrementar(),
                  child: const Text('Decrementar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
