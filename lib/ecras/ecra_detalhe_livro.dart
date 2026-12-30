import 'package:material_ui/material_ui.dart';

// ecrã Detalhe do livro
class EcraDetalheLivro extends StatelessWidget {
  const EcraDetalheLivro({super.key});

  // livro falso
  // quando ligarmos ao Supabase isto sai
  static const Map<String, dynamic> livro = {
    'titulo': 'Memorial do Convento',
    'autor': 'José Saramago',
    'modalidade': 'Troca',
    'estado': 'Como novo',
    'categoria': 'Romance',
    'descricao': 'Lido uma vez. Capa sem marcas e páginas sem sublinhados.',
    'sinopse': 'No século XVIII, a construção do convento de Mafra cruza-se com a história de Baltasar e Blimunda.',
    'dono': 'Rita Almeida',
    'membroDesde': 'outubro de 2026',
    'entrega': 'em mão ou por correio',
  };

  @override
  Widget build(BuildContext context) {
    final titulos = Theme.of(context).textTheme.titleMedium;

    return Scaffold(
      // barra de topo
      appBar: AppBar(title: const Text('Livro')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ícone no lugar da foto até termos fotos
          Container(
            height: 220,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.menu_book, size: 72),
          ),
          const SizedBox(height: 8),

          // pontos da galeria, por agora só o primeiro ativo
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.circle, size: 10),
              SizedBox(width: 6),
              Icon(Icons.circle_outlined, size: 10),
              SizedBox(width: 6),
              Icon(Icons.circle_outlined, size: 10),
            ],
          ),
          const SizedBox(height: 16),

          // título e modalidade
          Row(
            children: [
              Expanded(
                child: Text(
                  livro['titulo'],
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              Chip(label: Text(livro['modalidade'])),
            ],
          ),
          Text(livro['autor']),
          const SizedBox(height: 12),

          // estado e categoria
          Wrap(
            spacing: 8,
            children: [
              Chip(label: Text('Estado: ${livro['estado']}')),
              Chip(label: Text(livro['categoria'])),
            ],
          ),
          const SizedBox(height: 16),

          // descrição do estado
          Text('Descrição do estado', style: titulos),
          const SizedBox(height: 4),
          Text(livro['descricao']),
          const SizedBox(height: 16),

          // sinopse
          Text('Sinopse', style: titulos),
          const SizedBox(height: 4),
          Text(livro['sinopse']),
          const SizedBox(height: 16),

          // dono do livro
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(livro['dono']),
              subtitle: Text('Membro desde ${livro['membroDesde']}'),
            ),
          ),

          // formas de entrega
          Card(
            child: ListTile(
              leading: const Icon(Icons.place_outlined),
              title: Text('Entrega: ${livro['entrega']}'),
            ),
          ),
        ],
      ),
      // botão fazer pedido, por agora não faz nada
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () {},
            child: const Text('Fazer pedido'),
          ),
        ),
      ),
    );
  }
}