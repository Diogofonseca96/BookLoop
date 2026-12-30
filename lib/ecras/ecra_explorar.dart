import 'package:material_ui/material_ui.dart';

class EcraExplorar extends StatefulWidget {
  const EcraExplorar({super.key});

  @override
  State<EcraExplorar> createState() => _EcraExplorarState();
}

class _EcraExplorarState extends State<EcraExplorar> {
  // filtros temporários
  final filtros = ['Todos', 'Venda', 'Troca', 'Doação'];
  int filtro = 0;

  // livros falsos temporários
  final livros = <Map<String, dynamic>>[
    {
      'titulo': 'Os Maias',
      'autor': 'Eça de Queirós',
      'modalidade': 1,
      'etiqueta': 'Venda · 8 €',
    },
    {
      'titulo': 'Memorial do Convento',
      'autor': 'José Saramago',
      'modalidade': 2,
      'etiqueta': 'Troca',
    },
    {
      'titulo': 'O Principezinho',
      'autor': 'Antoine de Saint-Exupéry',
      'modalidade': 3,
      'etiqueta': 'Doação',
    },
    {
      'titulo': 'Ensaio sobre a Cegueira',
      'autor': 'José Saramago',
      'modalidade': 1,
      'etiqueta': 'Venda · 6 €',
    },
    {
      'titulo': 'Mensagem',
      'autor': 'Fernando Pessoa',
      'modalidade': 2,
      'etiqueta': 'Troca',
    },
    {
      'titulo': 'A Cidade e as Serras',
      'autor': 'Eça de Queirós',
      'modalidade': 3,
      'etiqueta': 'Doação',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // filtrar por modalidade
    final lista = filtro == 0
        ? livros
        : livros.where((l) => l['modalidade'] == filtro).toList();
    return Scaffold(
      // barra de topo
      appBar: AppBar(
        title: const Text('Explorar'),
        actions: [
          // botão de filtros, por agora não faz nada
          IconButton(onPressed: () {}, icon: const Icon(Icons.tune)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // pesquisa só visual, ainda não pesquisa
            const SearchBar(
              hintText: 'Título, autor ou ISBN',
              leading: Icon(Icons.search),
            ),
            const SizedBox(height: 12),
            // chips de filtro
            Wrap(
              spacing: 8,
              children: [
                for (var i = 0; i < filtros.length; i++)
                  ChoiceChip(
                    label: Text(filtros[i]),
                    selected: i == filtro,
                    onSelected: (_) => setState(() => filtro = i),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            // grelha de livros
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.65,
                children: [
                  // um cartão por livro
                  for (final livro in lista)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ícone no lugar da capa até termos fotos
                            const Expanded(
                              child: Center(
                                child: Icon(Icons.menu_book, size: 48),
                              ),
                            ),
                            Text(
                              livro['titulo'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              livro['autor'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(livro['etiqueta']),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      // barra de baixo
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0, // Explorar
        destinations: const [
          NavigationDestination(icon: Icon(Icons.search), label: 'Explorar'),
          NavigationDestination(
            icon: Icon(Icons.add_box_outlined),
            label: 'Publicar',
          ),
          NavigationDestination(
            icon: Icon(Icons.inbox_outlined),
            label: 'Pedidos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
