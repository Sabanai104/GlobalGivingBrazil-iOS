# GlobalGiving Brasil — iOS

App iOS do **GlobalGiving Brasil**, feito em SwiftUI e pensado para o iOS 26 com **Liquid Glass**. O GlobalGiving é uma plataforma de financiamento coletivo sem fins lucrativos que conecta doadores a ONGs e projetos de base em quase todos os países do mundo. Este app leva essa experiência ao celular, em português: descobrir projetos, acompanhar campanhas de emergência e doar.

> Projeto em desenvolvimento. A aba **Início** está implementada; as abas Explorar, Favoritos, Presentes e Conta ainda mostram uma tela "Em breve".

<p align="center">
  <img src="docs/images/app-home.png" width="260" alt="Tela inicial do app">
  <img src="docs/images/app-home-loading.png" width="260" alt="Tela inicial carregando">
  <img src="docs/images/app-home-footer.png" width="260" alt="Fim da tela inicial">
</p>

## Sumário

- [Funcionalidades](#funcionalidades)
- [Design](#design)
- [Stack e requisitos](#stack-e-requisitos)
- [Como rodar](#como-rodar)
- [Arquitetura](#arquitetura)
  - [Páginas: VIP](#páginas-vip-clean-swift)
  - [Componentes: MVVM](#componentes-mvvm)
  - [Navegação](#navegação)
  - [Rede](#rede)
  - [Design system](#design-system)
- [Estrutura de pastas](#estrutura-de-pastas)
- [Testes](#testes)

## Funcionalidades

**Início**
- Hero com a campanha em destaque sobre foto em tela cheia, com busca e atalhos de notificações e carrinho em vidro.
- Estado de carregamento (skeleton) do hero, com brilho animado que respeita o **Reduzir Movimento**.
- Chips de categoria (Destaques, Novos, Quase financiados, Educação).
- Seções: projetos em destaque com progresso de arrecadação, números de impacto, "como funciona", recuperação de desastres, projetos quase financiados, novidades do blog, vale-presente, newsletter, selos de confiança e rodapé.
- Valores formatados em dólar no padrão brasileiro (`US$ 36.120`, `US$ 412 mil`).

**App**
- Splash animada: as peças do símbolo do GlobalGiving se encaixam sobre um círculo de vidro enquanto a Home carrega por baixo.
- Nav bar flutuante em Liquid Glass, com indicador de seleção animado.
- Fontes da marca (Aleo e Open Sans) com suporte a Dynamic Type.

## Design

O design completo está no Figma: [GlobalGiving — Design Mobile](https://www.figma.com/design/wNnV8EnYTMyV3hJvLKsRuv/GlobalGiving-%E2%80%94-Design-Mobile?node-id=6-2). A página **Liquid Glass** reúne as telas:

| # | Tela | Status no app |
|---|------|---------------|
| 01 | Início (incluindo scroll completo e loading) | Implementada |
| 02 | Explorar | Em breve |
| 03 | Projeto | Em breve |
| 04 | Doação | Em breve |
| 05 | Vale-presente | Em breve |

<p align="center">
  <img src="docs/images/design-home-loading.png" width="300" alt="Design: Início carregando (skeleton)">
</p>
<p align="center"><em>Design da Início em loading (skeleton)</em></p>

<p align="center">
  <img src="docs/images/design-tab-bar.png" width="390" alt="Design: nav bar em Liquid Glass">
</p>
<p align="center"><em>Design da nav bar em Liquid Glass</em></p>

Linguagem visual:
- **Cores da marca:** slate `#32404E`, teal `#457389`, laranja `#F08B1D` (ações e seleção), lima `#B2BB1E` (progresso) e amarelo `#FFD200` (números de impacto).
- **Tipografia:** Aleo Bold nos títulos; Open Sans no corpo, nos rótulos em caixa-alta e nos botões.
- **Superfícies:** Liquid Glass em controles e painéis sobre fotos; cartões brancos com sombra suave sobre fundo `#F4F6F7`. O tema é apenas claro.

## Stack e requisitos

- Xcode 26 ou superior, Swift 5 mode.
- iOS 26.2 (o target também compila para macOS e visionOS 26.2).
- SwiftUI, Observation (`@Observable`) e Swift Concurrency. Sem dependências externas.
- API pública do [GlobalGiving](https://www.globalgiving.org/api/).

## Como rodar

1. Clone o repositório:
   ```sh
   git clone https://github.com/Sabanai104/GlobalGivingBrazil-iOS.git
   cd GlobalGivingBrazil-iOS
   ```
2. Configure a chave da API. Ela não fica no repositório:
   ```sh
   cp Config/Secrets.example.xcconfig Config/Secrets.xcconfig
   # edite Config/Secrets.xcconfig e preencha GLOBALGIVING_API_KEY
   ```
   Uma chave pode ser obtida em [globalgiving.org/api](https://www.globalgiving.org/api/). Sem o arquivo, o projeto compila, mas o app para num `assertionFailure` em Debug.
3. Abra `GlobalGivingBrazil.xcodeproj` e rode o scheme **GlobalGivingBrazil** num simulador iOS 26.

Pela linha de comando:

```sh
xcodebuild -scheme GlobalGivingBrazil -destination 'platform=iOS Simulator,name=iPhone 17' build
```

## Arquitetura

O projeto usa **dois padrões, com uma regra simples para escolher entre eles**:

| O que é | Padrão | Exemplos |
|---------|--------|----------|
| **Página** (uma tela inteira, com casos de uso e navegação) | **VIP (Clean Swift)** | `Scenes/Home` |
| **Componente** (parte reutilizável ou autônoma de uma tela) | **MVVM** | `Components/TabBar`, `Scenes/Home/Views/HomeHero` |

A página orquestra os casos de uso e a navegação; os componentes cuidam do próprio estado. Em ambos os casos, uma **Factory** monta as dependências, e as views não criam workers nem clientes de rede.

### Páginas: VIP (Clean Swift)

O VIP separa a tela em um ciclo unidirecional: a **View** dispara ações no **Interactor**, que executa a regra de negócio (com ajuda do **Worker**) e entrega uma *Response* ao **Presenter**; o Presenter formata os dados num *ViewModel* pronto para exibir e o entrega à View. O **Router** cuida da navegação.

No SwiftUI, o papel do ViewController é feito por um **ViewStore** `@Observable`: o Presenter escreve nele, e a View o observa.

```mermaid
flowchart LR
    View["HomeView"] -- "load()<br/>selectCategory(Request)" --> Interactor["HomeInteractor"]
    Interactor -- "fetchContent()" --> Worker["HomeWorker"]
    Worker -- "HomeContent" --> Interactor
    Interactor -- "Response" --> Presenter["HomePresenter"]
    Presenter -- "ViewModel" --> Store["HomeViewStore<br/>(@Observable)"]
    Store -. "observa" .-> View
    View -- "route(to:)" --> Router["HomeRouter"]
    Router -- "selectTab" --> Tabs["Nav bar"]
```

| Peça | Arquivo | Responsabilidade |
|------|---------|------------------|
| Scene | `HomeScene.swift` | Monta o ciclo e mantém os componentes vivos. A `HomeView` a guarda em `@State`, para que store e interactor continuem sendo o mesmo par quando a view pai é reavaliada. |
| Factory | `HomeFactory.swift` | Cria a cena e liga o router à nav bar. |
| Models | `HomeModels.swift` | Entidades (`HomeContent`) e, por caso de uso (`Home.Load`, `Home.SelectCategory`), os tipos `Request`, `Response` e `ViewModel`. |
| Interactor | `HomeInteractor.swift` (`HomeInteracting`) | Regras: carregar o conteúdo, selecionar categoria, ignorar seleções inválidas. |
| Worker | `HomeWorker.swift` (`HomeWorkerProtocol`) | Fonte dos dados. Hoje é `HomeStaticWorker`, com conteúdo fixo, que será substituído pela API. |
| Presenter | `HomePresenter.swift` (`HomePresentationLogic`) | Formatação: moeda em `pt_BR`, percentuais, numeração dos passos, ícones dos selos. |
| ViewStore | `HomeViewStore.swift` (`HomeStoring`) | Estado observável exibido pela tela. |
| Router | `HomeRouter.swift` (`HomeRouting`) | Traduz `HomeRoute` (busca, ver todos, vale-presente…) em navegação. |
| View | `HomeView.swift` e `Views/` | Layout. As seções ficam em arquivos próprios em `Views/`. |

Cada peça depende de um protocolo, então o Interactor pode ser testado com um Presenter falso, e o Presenter com um ViewStore falso.

### Componentes: MVVM

Componentes com estado próprio seguem MVVM, com o estado da tela isolado num objeto observável:

```mermaid
flowchart LR
    Factory["*Factory.make()"] --> ViewModel
    Factory --> View
    View -- "ações" --> ViewModel["*ViewModel"]
    ViewModel -- "fetch" --> Worker["*Worker"]
    Worker -- "request" --> Network["NetworkClient"]
    ViewModel -- "escreve" --> State["*ViewState<br/>(@Observable)"]
    State -. "observa" .-> View["*View"]
```

| Peça | Responsabilidade |
|------|------------------|
| `*Factory` | Cria worker, view state e view model, e devolve a view pronta. |
| `*ViewModel` | Recebe as ações da view, chama o worker e atualiza o estado. |
| `*ViewState` | `@Observable` com um enum de estado, como `loading`, `success(response)` e `failure`. |
| `*Worker` | Busca os dados por meio do `NetworkClientProtocol`. |
| `*View` | Renderiza cada estado, como o skeleton em `loading`. |
| Model | Tipos `Decodable` da resposta (`Model/`). |

Exemplos no projeto:
- **`HomeHero`**: busca o destaque em `/featured/projects` e alterna entre o conteúdo e o skeleton com brilho animado.
- **`TabBar`**: `TabBarViewModel` guarda os itens e a aba selecionada, e é a fonte única de verdade da navegação.

### Navegação

```mermaid
flowchart TD
    App["GlobalGivingBrazilApp"] --> Splash["SplashView<br/>(sobreposta)"]
    App --> Main["MainTabView"]
    Main --> TabView["TabView<br/>(barra nativa oculta no iOS)"]
    Main --> Bar["TabBarView<br/>(overlay em Liquid Glass)"]
    Bar <--> VM["TabBarViewModel"]
    TabView --> Home["Home (VIP)"]
    TabView --> Soon["Explorar · Favoritos · Presentes · Conta<br/>(Em breve)"]
    Home -- "HomeRouter → selectTab" --> VM
```

- O `MainTabView` mantém um `TabView` nativo, que preserva o estado de cada aba. No iOS, ele esconde a barra do sistema e sobrepõe a `TabBarView` customizada, reservando o espaço dela com `safeAreaInset`. Em macOS e visionOS fica a barra nativa.
- As páginas não conhecem o `TabBarViewModel`: recebem uma closure `selectTab`, chamada pelo Router.
- A splash é exibida por cima do app já montado, então a Home carrega durante a animação.

### Rede

`Network/` contém um cliente genérico e testável:

- `NetworkClientProtocol.request(_:method:parameters:body:headers:responseType:)` monta `baseURL + path`, codifica o body como JSON e decodifica a resposta em qualquer `Decodable`.
- O `api_key` é sempre incluído como query parameter e não pode ser sobrescrito.
- Os erros são tipados (`async throws(NetworkError)`).
- `APIConfiguration` lê a chave do `Info.plist`, que a recebe de `Config/Secrets.xcconfig` via `Config/App.xcconfig`.

### Design system

`DesignSystem/` centraliza a identidade visual:

| Arquivo | Conteúdo |
|---------|----------|
| `BrandColors.swift` | Tokens de cor da marca, neutros e skeleton. |
| `BrandTypography.swift` | Registro das fontes do bundle, `.aleo(_:)`, `.openSans(_:_:)` (com Dynamic Type) e o componente `Eyebrow`. |
| `LiquidGlass.swift` | `glassSurface(_:in:interactive:)`, o ponto único de aplicação do Liquid Glass, com as variantes `regular`, `clear`, `dimmed`, `accent` e `selected` e o fallback do visionOS. Também traz o `GlassButtonStyle`. |
| `Components.swift` | Peças compartilhadas: `FillImage`, `FundingProgressBar`, `SectionHeader`, `SectionIntro` e `cardSurface()`. |

## Estrutura de pastas

```
GlobalGivingBrazil/
├── GlobalGivingBrazilApp.swift   # Entrada: fontes, splash e MainTabView
├── Components/
│   └── TabBar/                   # Componente MVVM (Model, ViewModel, View, Factory)
├── DesignSystem/                 # Cores, tipografia, Liquid Glass e peças compartilhadas
├── Network/                      # NetworkClient, configuração da API e erros
├── Scenes/
│   ├── Main/                     # MainTabView
│   ├── Splash/                   # Splash animada
│   └── Home/                     # Página VIP
│       ├── Home*.swift           # Scene, Factory, Interactor, Presenter, Router, Store, Worker, Models
│       └── Views/
│           ├── Home*Section(s).swift
│           └── HomeHero/         # Componente MVVM (ViewModel, ViewState, Worker, Factory, Model)
├── Resources/Fonts/              # Aleo e Open Sans (licença OFL)
└── Assets.xcassets/              # Ícones (SVG template) e imagens da Home
Config/                           # App.xcconfig e exemplo de segredos
```

O projeto usa pastas sincronizadas do Xcode: arquivos criados dentro de `GlobalGivingBrazil/` entram no target sem editar o `project.pbxproj`.

## Testes

```sh
# Todos os testes unitários
xcodebuild test -scheme GlobalGivingBrazil \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -only-testing:GlobalGivingBrazilTests

# Um teste específico
xcodebuild test -scheme GlobalGivingBrazil \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -only-testing:GlobalGivingBrazilTests/HomeSceneTests/testRouterSwitchesTabs
```

`HomeSceneTests` cobre o ciclo VIP da Home: a formatação do conteúdo pelo Presenter, a seleção de categorias e a troca de aba pelo Router.

## Licenças

As fontes Aleo e Open Sans são distribuídas sob a SIL Open Font License (veja `Resources/Fonts/*-OFL.txt`).
