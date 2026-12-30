import 'package:material_ui/material_ui.dart';

import 'ecra_entrar.dart';

// Os dois tipos de conta, com os mesmos nomes do diagrama UML.
enum TipoUtilizador { pessoal, empresarial }

class EcraCriarConta extends StatefulWidget {
  const EcraCriarConta({super.key});

  @override
  State<EcraCriarConta> createState() => _EcraCriarContaState();
}

class _EcraCriarContaState extends State<EcraCriarConta> {
  // Guarda o botão que está escolhido. Começa em "Pessoal".
  TipoUtilizador _tipo = TipoUtilizador.pessoal;

  // Guarda se a caixa dos termos tem o visto.
  bool _aceitouTermos = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Criar conta'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Tipo de conta'),
              const SizedBox(height: 8),
              SegmentedButton<TipoUtilizador>(
                segments: const [
                  ButtonSegment(
                    value: TipoUtilizador.pessoal,
                    label: Text('Pessoal'),
                  ),
                  ButtonSegment(
                    value: TipoUtilizador.empresarial,
                    label: Text('Livraria'),
                  ),
                ],
                selected: {_tipo},
                onSelectionChanged: (escolha) {
                  setState(() {
                    _tipo = escolha.first;
                  });
                },
              ),
              const SizedBox(height: 24),
              // Campos que mudam com o tipo de conta
              if (_tipo == TipoUtilizador.pessoal)
                const CampoTexto(rotulo: 'Nome', dica: 'O teu nome')
              else
                const Column(
                  children: [
                    CampoTexto(
                      rotulo: 'Nome da livraria',
                      dica: 'Ex.: Livraria Central',
                    ),
                    CampoTexto(
                      rotulo: 'Morada',
                      dica: 'Rua, n.º, código postal',
                    ),
                  ],
                ),
              // Campos iguais para os dois tipos de conta
              const CampoTexto(
                rotulo: 'Email',
                dica: 'nome@exemplo.pt',
                teclado: TextInputType.emailAddress,
              ),
              const CampoTexto(
                rotulo: 'Telefone',
                dica: '(opcional)',
                teclado: TextInputType.phone,
              ),
              const CampoTexto(
                rotulo: 'Palavra-passe',
                dica: 'Mínimo 8 caracteres',
                esconder: true,
              ),
              const CampoTexto(
                rotulo: 'Confirmar palavra-passe',
                dica: 'Repete a palavra-passe',
                esconder: true,
              ),
              CheckboxListTile(
                value: _aceitouTermos,
                onChanged: (valor) {
                  setState(() {
                    _aceitouTermos = valor ?? false;
                  });
                },
                title: const Text(
                  'Aceito os termos e a política de privacidade',
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _aceitouTermos ? () {} : null, // só fica ativo depois de aceitar os termos
                child: const Text('Criar conta'),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Já tens conta?'),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (context) => const EcraEntrar(),
                        ),
                      );
                    },
                    child: const Text('Entrar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Um campo do formulário: o rótulo em cima e a caixa de texto em baixo.
class CampoTexto extends StatelessWidget {
  const CampoTexto({
    super.key,
    required this.rotulo,
    required this.dica,
    this.esconder = false,
    this.teclado = TextInputType.text,
  });

  final String rotulo;
  final String dica;
  final bool esconder;
  final TextInputType teclado;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(rotulo),
          const SizedBox(height: 4),
          TextField(
            obscureText: esconder,
            keyboardType: teclado,
            decoration: InputDecoration(
              hintText: dica,
              border: const OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}
