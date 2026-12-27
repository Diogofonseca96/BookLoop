## Como o projeto foi iniciado

A base Android foi gerada com o Flutter 3.50.4. O ponto de entrada é `lib/main.dart`. 

```sh
flutter create --empty --platforms=android --org pt.bookloop --project-name bookloop .
```

## Correr a app

Flutter SDK (3.50.4 ou +) e o Android Studio com o Android SDK. https://developer.android.com/studio?hl=pt-br
```sh
git clone https://github.com/Diogofonseca96/BookLoop.git
cd BookLoop
flutter doctor
flutter pub get
flutter devices
flutter run
```

## Work

Uma branch é uma linha de trabalho para cada tarefa. Ao começar, fazer sempre pull para ir buscar as últimas atualizacoes

```sh
git pull
```

A branch master costuma ser o init do projeto, mas a main será a principal. Fazer sempre branches novas por exemplo git switch -c nome-da-branch, ou entao fazer diretamente no github desktop.
Quando tudo tiver desenvolvido na branch do login (exemplo). Fazer commit (identifica os ficheiro alterados e mete-se uma mensagem), push para enviar para o repositorio e fazer merge (juntar) para a main e faz-se isso da seguinte forma:

```sh
git checkout login
```
Desenvolve-se, depois quando tiver (nao precisa de ser tudo de uma vez, pode ser aos blocos)
```sh
git commit -m "Criacao ecrã de login"
git push 
```
Depois de fazer os commits todos (quando se tem ja tudo feito dessa branch)
```sh
git checkout main
git merge login
```

No GitHub, abre um **pull request** da tua branch para `main` e pede a um colega para rever.
Esta frase em cima é como se trabalha profissionalmente, faz-se pull requests que é basicamente "Pedidos de merge" onde um superior aceita ou recusa (verificacao de codigo). Mas visto que nos nao temos assim muito tempo para reunir e a app é pequena nao é necessario.

Fazer **merge** junta as alterações à branch principal, que neste repositório se chama `main` e noutros projetos pode chamar-se `master`. Depois do merge, volta à `main` e corre `git pull`.
