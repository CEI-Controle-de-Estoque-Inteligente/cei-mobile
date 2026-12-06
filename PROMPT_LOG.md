# PROMPT_LOG — Governança de IA

Registro do uso de assistentes de IA no desenvolvimento do CEI Mobile, conforme a Seção 13 do enunciado.
Todo código gerado é revisado por um integrante antes do commit.

## Ferramentas utilizadas

| Ferramenta | Versão/Modelo | Finalidade |
|---|---|---|
| Claude | Claude Opus 5.5 | Estrutura do projeto, schema Supabase, telas e ViewModels, testes, CI, README |
| Claude Code + skill `interface-design` | — | Teste de redesenho visual (rejeitado pela equipe, ver #03) |

## Registro de Prompts

### #01 — 26/10/2026 — João Vitor da Silva — Claude

- **Objetivo:** gerar a base da Sprint 0: estrutura MVVM, tema claro/escuro persistido, splash, login estruturado, README e lista de issues.
- **Prompt:** "Me ajude a fazer a entrega da Sprint 0 do app mobile do Projeto Integrador CEI (Flutter), seguindo o enunciado anexo: estrutura de pastas, tema global claro/escuro, tela de autenticação, README, PROMPT_LOG e quadro ágil."
- **Resultado:** Aceito com ajustes.
- **Arquivos afetados:** `lib/**`, `test/**`, `README.md`, `.gitignore`, `analysis_options.yaml`.
- **Observações críticas:**
  - Conferido que nenhum widget descontinuado foi usado (`WillPopScope`, `Color.withOpacity`, `RaisedButton`, `headline1`).
  - Conferido `dispose()` de `TextEditingController`, `FocusNode` e `Timer`, e `mounted` após `await`.
  - O `LoginViewModel` chamava `notifyListeners()` depois que o roteador já tinha descartado a tela: corrigido (Refatoração 1).
  - O seletor de tema estourava a largura em telas de 360 dp: corrigido (Refatoração 2).
  - A autenticação desta sprint é preliminar e está isolada atrás da interface `AuthRepository`, para troca pelo Supabase na Sprint 1.

### #02 — 26/10/2026 — João Vitor da Silva — Claude

- **Objetivo:** implementar os módulos do PI no app (autenticação Supabase, RBAC, dashboard, estoque, vendas, equipe, assistente, offline) a partir dos documentos de requisitos do PI.
- **Prompt:** "Agora precisamos finalizar o projeto. A documentação do PI está no contexto (requisitos de negócio, funcionais e especificação). Monte o app completo seguindo o enunciado da UC."
- **Resultado:** Aceito com ajustes (refatorações 3 a 7).
- **Arquivos afetados:** `lib/**`, `test/**`, `supabase/schema.sql`, `.github/workflows/ci.yml`.
- **Observações críticas:**
  - O schema SQL foi validado num PostgreSQL local antes do uso: cadastro com código inválido, vendedor tentando inserir produto, estoquista tentando vender, venda acima do estoque, envio duplicado da mesma venda e isolamento entre duas empresas.
  - A primeira versão controlava permissões só na interface; o enunciado exige backend. Foram criadas políticas RLS, funções `minha_empresa()`/`meu_cargo()` e trigger que impede alterar a quantidade fora das RPCs.
  - O documento do PI diz que o sistema não funciona offline, mas a UC exige (C4.4). Decisão: offline parcial (consulta + fila), com o servidor como fonte da verdade — registrado no README.

### #03 — 17/11/2026 — João Vitor da Silva — Claude Code (skill interface-design)

- **Objetivo:** testar um redesenho visual completo (tokens novos, fontes IBM Plex, régua de estoque, dashboard com número em destaque).
- **Prompt:** uso da skill `/interface-design` no Claude Code, em duas etapas (design system e telas).
- **Resultado:** **Rejeitado.** As alterações foram revisadas no app rodando e descartadas (`git stash`), sem commit na `main`.
- **Observações críticas:**
  - A régua de estoque com traço escuro do mínimo ficou visualmente confusa para o público-alvo (comerciantes com pouca experiência digital).
  - O dashboard com cards lado a lado em telas largas piorou a leitura em relação aos cards empilhados.
  - Um problema real apareceu nesse teste e foi aproveitado: o logo estourava 10 px durante a animação Hero (Refatoração 8).
  - Lição: um redesenho grande deve ser validado em telas reais antes de aprovar a etapa seguinte.

### #04 — 17/11/2026 — João Vitor da Silva — Claude

- **Objetivo:** permitir que o gerente defina os descontos sugeridos e aplique promoções que valham nas vendas (RN002 do módulo Estoque).
- **Prompt:** "Tem a opção do gerente colocar quanto ele quer dar de desconto? [...] A 1 e a 2 seriam uma boa: a 1 eles decidem o quanto dar de desconto, e a 2 para completar."
- **Resultado:** Aceito.
- **Arquivos afetados:** `supabase/migrations/002_descontos_promocoes.sql`, `lib/data/models/tabela_descontos.dart`, `lib/features/estoque/views/promocao_card.dart`, `lib/features/settings/views/descontos_view.dart`.
- **Observações críticas:**
  - A primeira ideia guardava a promoção como um campo comum do produto; isso deixaria o estoquista alterar preço promocional por `UPDATE` direto. Corrigido com RPC exclusiva do gerente e trigger que bloqueia a alteração fora dela.
  - Ao editar o preço de um produto em promoção, o preço promocional ficava desatualizado: o trigger passou a recalcular.
  - Regras testadas num PostgreSQL local (estoquista e outra empresa bloqueados, venda com e sem promoção).
  - Commit: [4ba96bd](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/4ba96bd).

### #05 — 30/11/2026 — João Vitor da Silva — Claude

- **Objetivo:** fechar os entregáveis finais: recuperação de senha real, APK em Releases, README e PROMPT_LOG.
- **Prompt:** "Preciso finalizar meu projeto, pois preciso entregar ainda hoje." (com o enunciado anexado)
- **Resultado:** Aceito com ajustes (Refatoração 9).
- **Observações críticas:**
  - O APK é gerado no GitHub Actions porque o notebook da equipe não permite o Modo de desenvolvedor do Windows.
  - Commit: [86f3c18](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/86f3c18).

### #06 — 06/12/2026 — João Vitor da Silva — Claude

- **Objetivo:** reposicionar o app como extensão do CEI SaaS, decisão tomada em grupo (sugestão de João Volkmann): foco em acompanhar vendas, validades e quantidade em estoque.
- **Prompt:** "Como o nosso projeto principal é o CEI SaaS, a ideia desse mobile seria ser uma extensão [...] remover a opção vender produtos, o máximo ideal seria deixar a opção de adicionar estoque."
- **Resultado:** Aceito com ajustes. A IA perguntou o que fazer com a aba Vendas, com a saída de estoque e com as promoções; a equipe decidiu manter Vendas só para consulta, manter a baixa por perda (produto vencido/avariado) e manter as promoções.
- **Observações críticas:**
  - Removidos a tela Nova venda, o botão "Vender este produto", o atalho do dashboard e a rota `/vendas/nova`. O ajuste de inventário saiu da tela de movimentação.
  - Como os bancos do SaaS e do mobile ainda são separados, as vendas exibidas no app vêm dos dados de demonstração; a integração fica registrada como próximo passo no README.

## Refatorações Manuais Críticas

### Refatoração 1 — notifyListeners após dispose no login

- **Categoria:** Bug / Ciclo de vida
- **Código gerado (antes):**

```dart
} finally {
  _isLoading = false;
  notifyListeners();
}
```

- **Problema identificado:** após o login, o `SessionViewModel` notifica o `GoRouter`, que redireciona para a Home e descarta a tela de login (e seu `LoginViewModel`). O `finally` executa depois disso e chama `notifyListeners()` em um `ChangeNotifier` já descartado, gerando exceção em modo debug.
- **Código refatorado (depois):**

```dart
} finally {
  _isLoading = false;
  if (!_disposed) notifyListeners();
}

bool _disposed = false;

@override
void dispose() {
  _disposed = true;
  super.dispose();
}
```

- **Justificativa técnica:** a documentação de `ChangeNotifier` determina que o objeto não deve ser usado após `dispose()`. A flag garante que a notificação só ocorre enquanto há ouvintes válidos.
- **Commit:** [58c2a83](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/58c2a83)
- **Responsável:** João Vitor da Silva (revisão e decisão)

### Refatoração 2 — overflow do seletor de tema em telas pequenas

- **Categoria:** Responsividade (C1.4)
- **Código gerado (antes):** `SegmentedButton` com ícone + texto fixos nos três segmentos.
- **Problema identificado:** em 360x640 com o padding da tela, os três segmentos rotulados não cabem na largura disponível e causam overflow.
- **Código refatorado (depois):**

```dart
return LayoutBuilder(
  builder: (context, constraints) {
    final compact = constraints.maxWidth < _compactBreakpoint;
    return SegmentedButton<ThemeMode>(
      segments: [
        for (final (mode, icon, label) in _options)
          ButtonSegment(
            value: mode,
            icon: Icon(icon),
            label: compact ? null : Text(label),
            tooltip: 'Tema: $label',
          ),
      ],
      // ...
    );
  },
);
```

- **Justificativa técnica:** `LayoutBuilder` adapta o componente ao espaço real; em modo compacto o rótulo continua acessível via `tooltip`/semântica. Coberto pelo teste `login não estoura em tela pequena (360x640)`.
- **Commit:** [58c2a83](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/58c2a83)
- **Responsável:** João Vitor da Silva (revisão e decisão)

### Refatoração 3 — botões com largura infinita quebravam diálogos

- **Categoria:** Bug / Layout
- **Código gerado (antes):**

```dart
filledButtonTheme: FilledButtonThemeData(
  style: FilledButton.styleFrom(
    minimumSize: const Size.fromHeight(AppSizes.minTouchTarget),
  ),
),
```

- **Problema identificado:** `Size.fromHeight` define largura mínima **infinita**. Qualquer `FilledButton` dentro de uma `Row` ou nas ações de um `AlertDialog` gera o erro "BoxConstraints forces an infinite width".
- **Código refatorado (depois):**

```dart
minimumSize: const Size(64, AppSizes.minTouchTarget), // tema: altura de 48 dp

// CeiButton decide quando ocupar a largura toda:
child: expand ? SizedBox(width: double.infinity, child: button) : button,
```

- **Justificativa técnica:** o tema garante o alvo de toque de 48 dp (acessibilidade) sem impor largura; a largura total passa a ser uma opção explícita do componente.
- **Commit:** [44361a7](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/44361a7)
- **Responsável:** João Vitor da Silva (revisão e decisão)

### Refatoração 4 — cards do dashboard estouravam com fonte ampliada

- **Categoria:** Responsividade / Acessibilidade (C1.4, C1.5)
- **Código gerado (antes):**

```dart
gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: 260,
  mainAxisExtent: 148,
),
```

- **Problema identificado:** altura fixa de 148 px. Com a fonte do sistema em 1,3x, o texto do card não cabe e aparece a faixa amarela de overflow.
- **Código refatorado (depois):**

```dart
gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: 260,
  mainAxisExtent: 150 * (MediaQuery.textScalerOf(context).scale(14) / 14).clamp(1.0, 2.2).toDouble(),
),
```

- **Justificativa técnica:** a altura acompanha o `TextScaler` do sistema, respeitando a preferência de acessibilidade do usuário.
- **Commit:** [44361a7](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/44361a7)
- **Responsável:** João Vitor da Silva (revisão e decisão)

### Refatoração 5 — respostas antigas sobrescrevendo a busca

- **Categoria:** Bug / Concorrência
- **Código gerado (antes):**

```dart
Future<void> recarregar() async {
  _carregando = true;
  final pagina = await buscarPagina(0);
  _itens..clear()..addAll(pagina.itens);
}
```

- **Problema identificado:** digitando rápido na busca, a resposta de "arr" podia chegar **depois** da resposta de "arroz" e substituir a lista certa pela errada.
- **Código refatorado (depois):**

```dart
final req = ++_requisicao;
final pagina = await buscarPagina(0);
if (req != _requisicao) return; // resposta antiga: descarta
```

- **Justificativa técnica:** cada recarga recebe um número; só a mais recente pode alterar o estado. Somado ao `Debouncer`, evita consultas desnecessárias e resultados trocados.
- **Commit:** [44361a7](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/44361a7)
- **Responsável:** João Vitor da Silva (revisão e decisão)

### Refatoração 6 — venda duplicada ao reenviar a fila offline

- **Categoria:** Arquitetura / Integridade de dados (C4.7)
- **Código gerado (antes):** a RPC `registrar_venda(p_produto, p_quantidade)` sempre inseria uma nova venda.
- **Problema identificado:** se a internet cair **depois** de o servidor gravar a venda, mas antes da resposta chegar, o app guarda a operação na fila e a envia de novo, baixando o estoque duas vezes.
- **Código refatorado (depois):**

```sql
create or replace function registrar_venda(p_id uuid, p_produto uuid, p_quantidade integer) ...
  select * into v_venda from vendas where id = p_id;
  if found then return v_venda; end if; -- já processada: não duplica
```

```dart
final vendaId = IdGenerator.uuidV4(); // gerado no app, reutilizado no reenvio
```

- **Justificativa técnica:** operação **idempotente**: o mesmo ID pode ser enviado várias vezes com o mesmo resultado. Testado no PostgreSQL local chamando a RPC duas vezes com o mesmo ID.
- **Commit:** [44361a7](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/44361a7)
- **Responsável:** João Vitor da Silva (revisão e decisão)

### Refatoração 7 — APIs descontinuadas / quebras de versão

- **Categoria:** Legado/descontinuado
- **Problemas identificados e correções:**
  - `Supabase.initialize(anonKey: ...)` está marcado como `@Deprecated` na versão 2.18 → trocado por `publishableKey`.
  - `DropdownButtonFormField(value: ...)` está descontinuado → `initialValue`.
  - `switch` exaustivo em `DioExceptionType` quebraria quando o Dio adicionou `transformTimeout` (5.11) → uso de `default` para os casos genéricos.
- **Justificativa técnica:** o enunciado (Seção 13) penaliza APIs descontinuadas; as versões foram conferidas no código-fonte de cada pacote.
- **Commit:** [44361a7](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/44361a7)
- **Responsável:** João Vitor da Silva (revisão e decisão)

### Refatoração 8 — logo estourando na animação entre splash e login

- **Categoria:** Responsividade (C1.4)
- **Código gerado (antes):** `CeiLogo` era uma `Column` com tamanho fixo dentro de um `Hero`.
- **Problema identificado:** durante o voo do `Hero`, a altura disponível cai para ~158 px e a coluna estourava 10 px ("RenderFlex overflowed"), mostrando a faixa amarela e preta por uma fração de segundo.
- **Código refatorado (depois):**

```dart
child: FittedBox(
  fit: BoxFit.scaleDown,
  child: Column(mainAxisSize: MainAxisSize.min, children: [...]),
),
```

- **Justificativa técnica:** com pouco espaço o logo reduz em escala; com espaço sobrando mantém o tamanho natural. Coberto por `test/widgets/cei_logo_test.dart` (alturas de 158, 120 e 80 px).
- **Commit:** [468116c](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/468116c)
- **Responsável:** João Vitor da Silva (revisão e decisão)

### Refatoração 9 — recuperação de senha por código não funcionava no Supabase gratuito

- **Categoria:** Bug / Integração com backend (C2.4)
- **Código gerado (antes):**

```dart
await _auth.resetPasswordForEmail(email);            // e-mail com link
await _auth.verifyOTP(email: email, token: codigo, type: OtpType.recovery); // app pedia um código
```

- **Problema identificado:** o app pedia um código de 6 dígitos, mas no plano gratuito o Supabase não permite editar o modelo do e-mail (exige SMTP próprio) e o e-mail padrão só traz um **link**. A tela de recuperação era, na prática, de fachada.
- **Código refatorado (depois):**

```dart
await _auth.resetPasswordForEmail(email,
    redirectTo: kIsWeb ? '${Uri.base.origin}${Uri.base.path}' : Env.deepLinkAuth);

// SessionViewModel: o link dispara o evento passwordRecovery
_auth.onAuthStateChange.where((s) => s.event == AuthChangeEvent.passwordRecovery)
// e o roteador mantém o usuário em /nova-senha até ele definir a senha
```

- **Justificativa técnica:** usa o fluxo oficial do Supabase (PKCE). Na web o link volta ao próprio site; no Android abre o app pelo deep link `br.senai.cei://login-callback`. Conferido no código-fonte do `gotrue` que os eventos ficam num `ReplaySubject`, então o evento não se perde se chegar antes de o app começar a escutar.
- **Commit:** [86f3c18](https://github.com/CEI-Controle-de-Estoque-Inteligente/cei-mobile/commit/86f3c18)
- **Responsável:** João Vitor da Silva (revisão e decisão)

## Lições aprendidas

- Código gerado por IA costuma "funcionar no caminho feliz": os problemas apareceram em fonte ampliada, telas pequenas, conexão instável e respostas fora de ordem. Testar esses cenários é obrigatório.
- Controle de acesso só na interface não é segurança. Toda regra de permissão foi duplicada no banco (RLS + RPCs).
- Testar o SQL num banco real antes de subir evitou erros que só apareceriam na demonstração.
- Conferir a versão atual de cada pacote evita usar APIs descontinuadas que a IA aprendeu em versões antigas.
- Nem toda sugestão de IA deve ser aceita: o redesenho com a skill `interface-design` foi testado, avaliado na tela e descartado por piorar a leitura.
- Limitações do plano gratuito do backend (modelos de e-mail) mudam o desenho da funcionalidade; vale testar o fluxo real cedo.
