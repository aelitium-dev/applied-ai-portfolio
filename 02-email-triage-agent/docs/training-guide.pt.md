# Formação Completa — Email Triage Agent

## 1. Objetivo desta formação

Este documento existe para explicar o `Email Triage Agent` de forma prática, humana e rigorosa.

A intenção não é só perceber "o que o workflow faz". A intenção é perceber:

- qual é o problema operacional que este projeto resolve
- como o workflow foi estruturado
- porque a classificação de email é mais difícil do que parece
- como o sistema lida com ambiguidade, spam, legal e urgência
- como falar deste projeto com clareza em contexto profissional

Este documento foi escrito para te ajudar a estudar, a explicar, a demonstrar e a ganhar fluidez mental.

---

## 2. O que este projeto é

O `Email Triage Agent` é um workflow que recebe um email, interpreta o conteúdo com ajuda de um modelo Claude, classifica esse email e transforma texto livre numa decisão operacional estruturada.

Em vez de deixar o email como texto desorganizado, o sistema tenta responder a perguntas como:

- isto é suporte?
- isto é faturação?
- isto parece vendas?
- isto é spam?
- isto é legal ou compliance?
- isto precisa de revisão humana?

O valor do projeto não está em “responder ao email”. Está em organizar o fluxo de decisão.

---

## 3. Problema de negócio que este projeto resolve

Muitas equipas recebem emails misturados no mesmo canal:

- pedidos de suporte
- problemas de faturação
- pedidos comerciais
- mensagens vagas
- spam
- temas sensíveis como contratos, GDPR ou ameaças legais

O problema não é apenas ler emails. O problema é decidir corretamente o que fazer a seguir.

Sem sistema, surgem falhas como:

- urgências não são detetadas a tempo
- pedidos legais caem em support
- mensagens ambíguas ficam sem dono
- o mesmo tipo de pedido é tratado de formas diferentes conforme a pessoa que o lê
- spam ou ruído consomem atenção humana

Este workflow foi desenhado para transformar esse caos em estrutura.

---

## 4. Estado atual do workflow

É importante seres precisa sobre o nível de maturidade atual.

O `Email Triage Agent` já tem:

- chamada real à Anthropic Claude API
- prompt com output estruturado
- validação pós-modelo
- fallback para JSON inválido
- marcação de `manual_review`
- logging de execução

Mas ainda não tem, neste momento:

- trigger real de inbox como Gmail ou IMAP
- persistência externa dedicada
- fila operacional de revisão humana ligada a uma ferramenta real

Isto significa que ele já é real no núcleo de classificação, mas ainda está em modo de execução controlada com `Manual Trigger` e `Sample Input`.

---

## 5. Estrutura técnica atual

O ficheiro principal do workflow é:

- `workflow/email-triage-agent.n8n.json`

A sequência atual é esta:

1. `Manual Trigger`
2. `Sample Input`
3. `Claude API Call`
4. `Validate Output`
5. `Build Log Entry`

Esta arquitetura é útil porque permite testar e depurar o raciocínio central antes de ligar o workflow a uma caixa de correio real.

---

## 6. O papel de cada node

### 6.1 `Manual Trigger`

Serve para lançar manualmente o workflow dentro do n8n.

Não é o trigger final ideal para produção, mas é ótimo para desenvolvimento porque permite testar o fluxo sem depender já de uma integração externa.

### 6.2 `Sample Input`

Este node cria um email de exemplo dentro do próprio workflow.

É uma forma de garantir que existe sempre um payload previsível para teste. Em desenvolvimento, isso acelera muito a aprendizagem.

### 6.3 `Claude API Call`

Este node envia o conteúdo do email à Anthropic Messages API.

O objetivo não é pedir uma resposta natural. O objetivo é pedir uma estrutura JSON rigorosa com:

- `category`
- `priority`
- `team`
- `summary`
- `needs_human_review`
- `confidence_note`

### 6.4 `Validate Output`

Este node é o filtro de segurança.

Ele valida se:

- o JSON é legível
- as categorias são válidas
- a prioridade é válida
- a equipa é válida
- o `summary` existe

Se algo vier mal, o sistema aplica fallback.

### 6.5 `Build Log Entry`

Este node finaliza o output e prepara um registo legível do que aconteceu.

Mesmo que ainda não haja persistência externa, este node ajuda a organizar a saída e a criar um rasto coerente da execução.

---

## 7. Categorias e porque elas importam

As categorias do projeto são:

- `support`
- `billing`
- `sales`
- `spam`
- `legal`
- `urgent_other`

A existência destas categorias mostra que o sistema não está a fazer uma classificação abstrata. Está a fazer classificação operacional.

Ou seja: a categoria não existe para análise bonita. Existe para decidir destino e prioridade.

---

## 8. Porque classificação de email é difícil

Muita gente subestima este tipo de problema porque “classificar emails” parece simples.

Na prática, é difícil porque um email pode ser:

- curto demais
- ambíguo
- misto
- urgente sem o dizer claramente
- legal sem usar palavras jurídicas óbvias
- spam com aparência legítima
- escrito em mais do que uma língua

É por isso que este projeto é valioso. Não está a resolver um caso escolar. Está a atacar um problema real e frequente.

---

## 9. O que significa `structured output` neste contexto

Em vez de pedir ao modelo uma opinião solta, o workflow exige uma resposta estruturada.

Exemplo do que se quer:

```json
{
  "category": "billing",
  "priority": "high",
  "team": "finance",
  "summary": "Customer reports duplicate invoice charge",
  "needs_human_review": false,
  "confidence_note": "Specific billing issue with explicit urgency"
}
```

Isto permite ligar classificação a automação real.

---

## 10. O que significa `priority`

A prioridade existe para responder à pergunta:

> "Este email deve ser tratado quando?"

No projeto, os níveis são:

- `high`
- `medium`
- `low`

Isto é importante porque nem todos os pedidos errados são urgentes, e nem todas as urgências pertencem à mesma equipa.

---

## 11. O que significa `team`

A equipa representa o destino operacional do pedido.

Exemplos:

- `customer_support`
- `finance`
- `sales`
- `legal`
- `manual_review`

Este campo é o equivalente prático de “para onde vai isto a seguir?”.

---

## 12. O que significa `needs_human_review`

Este campo evita automação cega.

Ele existe porque um sistema responsável não deve fingir certeza quando há ambiguidade.

Este campo deve ficar `true` quando:

- há várias intenções no mesmo email
- o destino não está claro
- o conteúdo é sensível
- a resposta do modelo não é suficientemente fiável

Este é um dos sinais mais fortes de maturidade do workflow.

---

## 13. Porque o `Validate Output` é tão importante

O validador faz uma coisa fundamental: recusa confiar cegamente no modelo.

Mesmo que o modelo seja bom, o sistema precisa de responder a perguntas como:

- o JSON é válido?
- os campos vieram todos?
- a categoria faz parte da lista permitida?
- a equipa faz sentido com a categoria?

Quando o output falha, o sistema não deve desabar. Deve entrar em fallback.

---

## 14. O que significa `fallback_applied`

`fallback_applied` quer dizer que a saída do modelo precisou de correção ou completamento.

Isto não é necessariamente um desastre. Pelo contrário: prova que o sistema tem proteção.

Exemplo:

- o modelo esquece o `summary`
- o validador cria um `summary` mínimo
- o workflow continua

Isto é muito melhor do que um crash silencioso.

---

## 15. O que este projeto já prova

Mesmo sem trigger de inbox real, este projeto já prova que sabes:

- estruturar uma classificação operacional
- definir enums úteis
- pedir output estruturado ao modelo
- validar esse output
- encaminhar ambiguidades para revisão humana
- pensar em fiabilidade antes de pensar em brilho visual

Isto já é muito mais interessante do que um simples “prompt engineer demo”.

---

## 16. Limites atuais do projeto

### 16.1 Ainda não há trigger real de caixa de correio

O workflow ainda não está ligado a Gmail, Outlook, IMAP ou outra fonte real.

### 16.2 Ainda não há persistência externa

O output ainda não está a ser guardado num sistema operacional externo como Notion, Airtable ou base de dados.

### 16.3 Ainda não há avaliação em lote

Ainda não existe uma comparação sistemática entre dataset esperado e outputs gerados em série.

### 16.4 Ainda não há queue humana real

A marcação de `manual_review` existe, mas a fila de revisão ainda não está ligada a um destino operacional concreto.

---

## 17. Como falar deste projeto em entrevista

Uma formulação forte seria:

> "I built an email triage workflow in n8n to classify inbound business messages into operational categories such as support, billing, sales, legal, and spam. The workflow calls Claude for structured classification, validates the JSON response, applies fallback logic when fields are missing, and flags ambiguous cases for manual review. The focus was reliability and routing quality, not just text generation."

---

## 18. Como explicar a uma pessoa não técnica

Podes dizer:

> "Este sistema recebe um email, percebe de que tipo de pedido se trata, decide quão urgente é e encaminha-o para a equipa certa. Quando o caso é ambíguo ou sensível, marca para revisão humana em vez de automatizar à força."

---

## 19. Resultados que queres conseguir demonstrar

Idealmente, quando fores mostrar o projeto, queres ter exemplos como:

- `billing` → `finance`
- `support` → `customer_support`
- `sales` → `sales`
- `legal` → `legal` ou `manual_review`
- `spam` → `manual_review`

O objetivo não é provar perfeição absoluta. O objetivo é provar raciocínio operacional consistente.

---

## 20. Próximo passo lógico deste projeto

O próximo passo de maior valor seria ligar o workflow a um trigger real, por exemplo:

- Gmail
- IMAP Email Trigger
- Outlook

Depois disso, o salto seguinte seria persistir resultados para:

- Notion
- Airtable
- Google Sheets
- Postgres

Mas isto só deve acontecer depois de o núcleo de classificação estar estável.

---

## 21. Troubleshooting rápido

### Problema: o modelo responde com texto livre

Verificar:

- o prompt está a exigir JSON explícito?
- o modelo está a receber instruções para devolver só JSON?

### Problema: `validation_status` não fica `ok`

Verificar:

- o modelo devolveu todos os campos?
- o `summary` existe?
- `team` e `category` pertencem às listas permitidas?

### Problema: tudo vai para `manual_review`

Verificar:

- o prompt está demasiado conservador?
- os casos de teste são realmente ambíguos?
- a regra de fallback está agressiva demais?

### Problema: spam parece legítimo

Verificar:

- o dataset inclui spam “quase legítimo”?
- o prompt diferencia suficientemente conteúdo promocional e pedido real?

---

## 22. Conclusão

O `Email Triage Agent` é um projeto forte porque pega num problema extremamente comum e mostra que sabes tratá-lo como sistema.

Não é apenas um exercício de classificação. É uma peça de automação aplicada com lógica de decisão, validação e responsabilidade operacional.

Mesmo sem trigger final de produção, já é um bom projeto para mostrar em candidatura porque demonstra:

- clareza estrutural
- raciocínio de routing
- noção de erro
- cuidado com automação responsável
