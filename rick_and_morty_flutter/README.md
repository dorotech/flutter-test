# rick_and_morty_flutter

Projeto: o projeto foi estruturado usando o padrão MVVM para organização e comunicação da camada de UI com o controle de estado dos Widgets, complementarmente com o padrão de Service que é onde eu estruturei a requisição para a API e Repository para tratar os erros e executar a lógica necessária.
O proejto foi testado usando um dispositivo com Android 14 de 6,7 polegadas. E para Web, o Google Chrome versão 138.0.7204.184

Tecnologias: Eu utilizei o desenvolvimento o Flutter 3.32.7 e dart 3.8.1

Além disso, estas foram as bibliotecas (packages) que usei no projeto e o motivo:
mobx: ^2.5.0 - MobX foi o package e controle de estados que utilizei
flutter_mobx: ^2.3.0 - Fornece o builder Observer para facilitar a "escuta" das mudanças de estado do MobX
http: ^1.4.0 - Package para lidar com as requisições HTTP
cached_network_image: ^3.4.1 - Package para baixar, exibir e cachear imagens
build_runner: ^2.5.4 - Usado para gerar o código dart
mobx_codegen: ^2.7.1 - Gerar código automaticamente do MobX a partir de uma classe com o modelo da minha ViewModel

Como compilar e rodar:

Com o SDK do flutter já instalado, abrir o terminal na pasta do projeto e executar o comando flutter devices. Escolher o dispositivo da lista (Browser ou dispositivo Android) que você quer executar o projeto, copiar o ID dele e executar o comando flutter run -d <dispositivo> --release. Dessa forma, o projeto irá compilar em modo release.
