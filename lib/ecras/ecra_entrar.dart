import 'package:material_ui/material_ui.dart';

import 'ecra_criar_conta.dart';
import 'ecra_explorar.dart';

class EcraEntrar extends StatefulWidget {
  const EcraEntrar({super.key});

  @override
  State<EcraEntrar> createState() => _EcraEntrarState();
}

class _EcraEntrarState extends State<EcraEntrar> {
  // Chave que nos dá acesso ao formulário
  final _formKey = GlobalKey<FormState>();

  // Corre quando se carrega em "Entrar"
  void _entrar() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (context) => const EcraExplorar()),
      );
    }
  }

  // Corre quando se carrega em "Criar conta"
  void _criarConta() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (context) => const EcraCriarConta()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entrar')),
      body: SafeArea(
        // Permite deslizar a página quando o teclado abre
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Campo do email
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                  validator: (valor) {
                    if (valor == null || valor.trim().isEmpty) {
                      return 'Escreve o teu email';
                    }
                    if (!valor.contains('@')) {
                      return 'O email não é válido';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                // Campo da palavra-passe
                TextFormField(
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Palavra-passe',
                    border: OutlineInputBorder(),
                  ),
                  validator: (valor) {
                    if (valor == null || valor.isEmpty) {
                      return 'Escreve a tua palavra-passe';
                    }
                    return null;
                  },
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Esqueci-me da palavra-passe'),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(onPressed: _entrar, child: const Text('Entrar')),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: _criarConta,
                  child: const Text('Criar conta'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}