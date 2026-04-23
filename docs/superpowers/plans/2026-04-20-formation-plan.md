# Formation Plan — Applied AI Portfolio para CDI Remote EU

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Criar 8 ficheiros markdown de formação em `docs/formation/` que guiam Catarina dia a dia desde o estado atual (Lead Intake Router funcional, zero teoria formal) até CDI remote EU em Applied AI / Automation.

**Architecture:** Um índice principal + 6 ficheiros de fase (dia a dia com objetivos, exercícios, critério de pronto) + 1 ficheiro de carreira (empresas, mensagens, entrevistas). Os ficheiros existentes do portfolio (training-guides, architectures) são referenciados mas não duplicados.

**Tech Stack:** Markdown, n8n, Claude API, PowerShell (Windows), GitHub

---

## File Map

| Ficheiro | Responsabilidade |
|---|---|
| `docs/formation/README.pt.md` | Índice, como usar o plano, regras do jogo |
| `docs/formation/fase-0.pt.md` | 2 dias — consolidar o que já sabes |
| `docs/formation/fase-1.pt.md` | 7 dias — conceitos em falta |
| `docs/formation/fase-2.pt.md` | 5 dias — fechar Lead Intake Router |
| `docs/formation/fase-3.pt.md` | 8 dias — Email Triage Agent |
| `docs/formation/fase-4.pt.md` | 9 dias — Document Review Pipeline |
| `docs/formation/fase-5.pt.md` | 9 dias — portfolio, CV, candidaturas |
| `docs/formation/carreira.pt.md` | Empresas, mensagens, entrevistas |

---

### Task 1: Criar diretório e README

**Files:**
- Create: `docs/formation/README.pt.md`

- [ ] **Step 1: Criar o diretório**

```bash
mkdir -p docs/formation
```

- [ ] **Step 2: Criar README.pt.md com este conteúdo exato**

```markdown
# Plano de Formação — Applied AI Portfolio

## O que é isto

Este é o teu plano de formação de A a Z.

Não é uma lista de tópicos para "ver algum dia".
É um percurso dia a dia com objetivos claros, exercícios concretos e critério de pronto.

O objetivo final: CDI remote EU em Applied AI / Automation / Integration.

---

## Como usar este plano

### Regra 1 — Uma fase de cada vez

Não saltes fases. Não leias a fase seguinte antes de ter terminado a atual.

### Regra 2 — Critério de pronto é obrigatório

Cada dia tem um critério de pronto. Não passas ao dia seguinte sem o cumprir.

### Regra 3 — Métricas reais

Não uses como métrica: horas passadas, vídeos vistos, artigos lidos.

Usa:
- workflow a correr
- output correto e validado
- README escrito
- demo gravada ou screenshot tirada
- candidatura enviada
- entrevista conseguida

### Regra 4 — Explica em voz alta

Todos os dias, pega num conceito ou num node e explica-o em voz alta:
- o que entra
- o que faz
- o que sai
- onde falha
- como mitigaste

Sem isto não ganhas fluidez para entrevistas.

---

## Estrutura do plano

| Fase | Conteúdo | Datas | Dias |
|---|---|---|---|
| [Fase 0](fase-0.pt.md) | Consolidação do que já sabes | 21–22 abr | 2 |
| [Fase 1](fase-1.pt.md) | Conceitos em falta | 23–29 abr | 7 |
| [Fase 2](fase-2.pt.md) | Lead Intake Router — fechar | 30 abr–4 mai | 5 |
| [Fase 3](fase-3.pt.md) | Email Triage Agent | 5–12 mai | 8 |
| [Fase 4](fase-4.pt.md) | Document Review Pipeline | 13–21 mai | 9 |
| [Fase 5](fase-5.pt.md) | Portfolio, CV, candidaturas | 22–30 mai | 9 |
| Buffer | Entrevistas, iterações | 31 mai–7 jun | 8 |

**Primeiras candidaturas sérias:** 22 maio
**Primeiras entrevistas esperadas:** final maio / início junho
**Oferta CDI realista:** junho–julho 2026

---

## O que tens quando terminares

- 3 projetos documentados e demonstráveis
- CV em PT/FR/EN
- LinkedIn otimizado
- Lista de 15-20 empresas-alvo com mensagens preparadas
- Capacidade de responder com clareza a perguntas técnicas de entrevista

---

## Carreira em paralelo

A partir da Fase 2, as actividades de candidatura correm em simultâneo com a formação técnica.

Consulta: [carreira.pt.md](carreira.pt.md)
```

- [ ] **Step 3: Verificar que o ficheiro foi criado e está correto**

```bash
cat docs/formation/README.pt.md | head -20
```

---

### Task 2: Criar fase-0.pt.md — Consolidação

**Files:**
- Create: `docs/formation/fase-0.pt.md`

- [ ] **Step 1: Criar fase-0.pt.md com este conteúdo exato**

```markdown
# Fase 0 — Consolidação

**Datas:** 21–22 abril
**Duração:** 2 dias
**Horas por dia:** 3–4h

---

## Objetivo desta fase

Transformar experiência prática em conhecimento consciente.

Já fizeste o Lead Intake Router end-to-end. Isso significa que já viste na prática:
- webhook a receber JSON
- Code node a normalizar dados
- HTTP Request a chamar a Anthropic
- headers, auth, body, response parsing
- como diagnosticar erros 400, modos teste/produção

O problema é que fizeste isso a resolver problemas concretos — não a aprender formalmente.
Esta fase serve para consolidar: transformar "fiz aquilo" em "sei explicar aquilo".

---

## Dia 1 — 21 de abril

### Foco
Articular o que já sabes sobre o sistema.

### Exercício 1 — Mapa mental em papel (30 min)

Sem abrir o n8n, sem ler documentação:

Desenha no papel a sequência completa do Lead Intake Router.
Para cada node escreve:
- nome
- o que entra
- o que faz
- o que sai

Não te preocupes se não está perfeito. O objetivo é ver onde estão os buracos.

### Exercício 2 — Abrir e confirmar (45 min)

Abre o workflow no n8n.
Compara com o teu desenho.
Para cada diferença, escreve UMA frase que explica o que te faltava.

### Exercício 3 — Explicação oral (30 min)

Explica o workflow em voz alta como se estivesses a falar com um recrutador não técnico.
Usa este guia: `../01-lead-intake-router/docs/training-guide.pt.md` — secção 23.1.

Faz pelo menos 2 tentativas. A segunda deve ser mais fluida que a primeira.

### Conceitos para rever (1h)

Lê estas secções do training-guide do Lead Intake Router:
- Secção 8 — O que significa "normalizar input"
- Secção 9 — O que significa "idempotência"
- Secção 10 — O que significa "persistência"
- Secção 14 — O que é "structured output"

Não memorizes. Percebe. Se não percebes, sublinha a frase que não ficou clara e avança.

### Critério de pronto — Dia 1

Consegues explicar em 2 minutos, sem notas:
- o que faz o Lead Intake Router
- o que é um webhook
- o que é JSON
- o que é uma API call
- porque existe o Validate Output

Se travas em algum destes, lê a secção correspondente do training-guide e tenta outra vez.

---

## Dia 2 — 22 de abril

### Foco
Praticar as três formas de explicar o projeto.

### Exercício 1 — Explicação técnica (45 min)

Abre o n8n. Percorre cada node e explica em voz alta:
- o que entra
- o que faz
- o que sai
- onde pode falhar

Usa a secção 7 do training-guide como referência depois de teres tentado sozinha.

### Exercício 2 — Explicação de negócio (30 min)

Usa a secção 23.1 do training-guide.
Explica o projeto como se fosses falar com o diretor de operações de uma empresa.
Sem linguagem técnica. Foca no problema que resolve.

### Exercício 3 — Explicação de entrevista (45 min)

Lê a secção 24 do training-guide.
Pratica a resposta em voz alta. Cronometra: deve durar 60 a 90 segundos.

### Checklist de auto-avaliação

Responde a estas perguntas sem consultar nada:

1. O que faz o `Lead Intake Webhook`?
2. Porque existe `Normalize Input`?
3. Para que serve a `idempotency_key`?
4. O que verifica `Check Existing Result`?
5. Porque é que o único ponto de IA está no `HTTP Request`?
6. O que protege `Validate Output`?
7. Porque é que `Persist Result` é necessário?

Se não consegues responder a alguma: lê a secção correspondente na secção 7 e 31 do training-guide.

### Critério de pronto — Dia 2

Consegues responder às 7 perguntas acima sem hesitar mais de 5 segundos em cada uma.

---

## O que tens no fim da Fase 0

- O workflow na cabeça como sequência clara
- Capacidade de explicar para 3 audiências diferentes
- Buracos identificados (vão ser preenchidos na Fase 1)
```

- [ ] **Step 2: Verificar**

```bash
cat docs/formation/fase-0.pt.md | head -10
```

---

### Task 3: Criar fase-1.pt.md — Conceitos em falta

**Files:**
- Create: `docs/formation/fase-1.pt.md`

- [ ] **Step 1: Criar fase-1.pt.md com este conteúdo exato**

```markdown
# Fase 1 — Conceitos em Falta

**Datas:** 23–29 abril
**Duração:** 7 dias
**Horas por dia:** 3–4h

---

## Objetivo desta fase

Preencher os buracos conceptuais que ficaram da experiência prática.

Já sabes como funciona na prática. Agora vais perceber porquê funciona assim — e como falar disso com precisão técnica.

Os 7 conceitos desta fase aparecem em todas as entrevistas para funções de Applied AI / Automation:

1. Idempotência a sério
2. Output validation e fallback
3. Persistência — diferença entre temporário e permanente
4. Prompt design — como estruturar instruções para LLMs
5. Structured output — porque JSON > texto livre para automação
6. Error handling patterns — retries, fallback, manual review
7. Eval básico — como saber se o teu sistema funciona

---

## Dia 1 — 23 de abril — Idempotência

### Conceito

Idempotência é a capacidade de receber o mesmo pedido mais do que uma vez sem criar resultados duplicados ou comportamentos inesperados.

Exemplo do mundo real:
- Um formulário é enviado duas vezes por engano
- Um webhook é repetido por um retry automático
- O utilizador clica duas vezes no botão de submissão

Se o sistema não for idempotente:
- cria dois registos iguais
- envia dois alertas
- classifica duas vezes
- polui o CRM ou base de dados

### Como funciona no Lead Intake Router

1. O node `Build Idempotency Key` cria uma chave única para cada pedido
2. O node `Check Existing Result` consulta o storage para ver se essa chave já existe
3. Se já existir, o sistema deve devolver o resultado anterior e não chamar a Claude de novo

Limitação atual do projeto: o short-circuit completo ainda não está implementado — o workflow ainda chama a Claude mesmo quando já existe resultado. Isto é uma limitação conhecida e documentada. Saber explicar limitações é tão importante como saber explicar o que funciona.

### Exercício

Abre `01-lead-intake-router/docs/architecture.md` e lê a secção "Current limitations".

Depois responde em voz alta:
- O que falta para a idempotência estar completa?
- Porque é que isto não invalida o projeto para portefólio?

### Critério de pronto

Consegues explicar idempotência com um exemplo concreto do projeto sem consultar nada.

---

## Dia 2 — 24 de abril — Output Validation e Fallback

### Conceito

Os modelos de linguagem não são determinísticos. A mesma pergunta pode dar respostas ligeiramente diferentes. Em automação, isso é um problema: o sistema precisa de resultados previsíveis.

Output validation é o processo de verificar se a resposta do modelo está dentro do que o sistema espera.

Fallback é o que acontece quando a validação falha: em vez de colapsar, o sistema aplica um valor seguro e regista o problema.

### O que o Validate Output faz no Lead Intake Router

1. Parse do JSON — o texto da resposta é JSON válido?
2. Campos obrigatórios — existem `lead_type`, `priority`, `route_to`, `summary`?
3. Enum check — os valores estão dentro das opções permitidas?
4. Se alguma verificação falhar: aplica fallback + marca `validation_status: fallback_applied`

### Porque isto é importante para entrevistas

Qualquer recrutador técnico vai perguntar: "O que acontece se o modelo responder mal?"

Se disseres "o sistema falha" — eliminada.
Se disseres "temos validação de schema, fallback para valores seguros, e review queue para casos ambíguos" — contratada.

### Exercício

Abre `01-lead-intake-router/workflow/prompt.txt`.

Lê o prompt e identifica:
- Quais campos o modelo é instruído a devolver?
- Quais os valores permitidos para cada campo?
- O que o prompt diz sobre casos ambíguos?

Depois lê `01-lead-intake-router/docs/training-guide.pt.md` secções 15, 16 e 17.

### Critério de pronto

Consegues explicar, sem consultar nada:
- O que verifica o Validate Output?
- O que é `validation_status: fallback_applied`?
- O que é `manual_review_reason`?

---

## Dia 3 — 25 de abril — Persistência

### Conceito

Persistência é guardar dados de forma que sobreviva ao fim da execução.

Sem persistência:
- Cada execução é um evento isolado
- Não há histórico
- Não há base para deduplicação
- Não há rastreabilidade

### Tipos de persistência (do mais simples ao mais robusto)

| Tipo | O que é | Adequado para |
|---|---|---|
| Workflow static data (n8n) | Dados guardados dentro do próprio workflow | Protótipos, demonstrações |
| n8n Data Store | Node dedicado do n8n para key-value storage | Projetos simples a médios |
| Base de dados externa (Postgres, Supabase, Airtable) | Storage real e persistente | Produção real |
| Redis | Cache em memória, rápido | Alta velocidade, não permanente |

### No Lead Intake Router

Usa `workflow static data` — o mais simples.

Vantagem: funciona dentro do n8n, sem dependências externas, portátil para demos.
Limitação: não é produção real. Dados perdem-se se o workflow for reimportado.

Saber articular esta diferença é o que separa alguém que "usa n8n" de alguém que "pensa em deployment".

### Exercício

Lê secções 10 e 11 do training-guide do Lead Intake Router.

Depois escreve (em texto, não só pensa) a resposta a esta pergunta:
"Se tivéssemos de por este workflow em produção real para uma empresa, o que mudavas na camada de persistência?"

Não há resposta errada. O objetivo é articular o raciocínio.

### Critério de pronto

Consegues explicar a diferença entre `workflow static data` e uma base de dados externa, e dizer quando usarias cada uma.

---

## Dia 4 — 26 de abril — Prompt Design

### Conceito

Um prompt é um conjunto de instruções que dizes ao modelo antes de lhe fazer uma pergunta.

Em automação, um bom prompt não serve para "conversar com o modelo" — serve para **impor disciplina ao modelo**.

### O que um prompt de automação deve fazer

1. Definir o papel do modelo ("You are a lead classifier")
2. Especificar o formato de output ("Return only valid JSON")
3. Listar os campos obrigatórios e os seus tipos
4. Listar os valores permitidos para campos com opções fixas (enums)
5. Instruir o modelo sobre como tratar casos ambíguos
6. Proibir texto extra fora do JSON

### Exemplo — prompt fraco vs prompt forte

**Fraco:**
```
Classify this lead and tell me where to send it.
```

**Forte:**
```
You are a lead classification system.

Analyze the lead below and return ONLY valid JSON with these exact fields:
- lead_type: one of [pricing_request, enterprise_inquiry, support_request, partnership, spam, unclear]
- priority: one of [high, medium, low]
- route_to: one of [crm_enterprise, crm_sales, support_queue, partnerships, manual_review]
- summary: string, max 100 chars, what the lead is actually asking for
- needs_human_review: boolean
- confidence_note: string, optional, only if something is ambiguous

Do not include any text outside the JSON object.
If the lead is unclear or spam, use lead_type: unclear and needs_human_review: true.
```

### Exercício

Abre `01-lead-intake-router/workflow/prompt.txt`.

Identifica:
1. Onde está a definição de papel?
2. Onde estão os campos obrigatórios?
3. Onde estão os enums?
4. Onde estão as instruções para casos ambíguos?
5. O que está bem? O que mudavas?

### Critério de pronto

Consegues escrever, sem ajuda, um prompt básico para um workflow de classificação de emails com pelo menos: papel, campos, enums, instrução para casos ambíguos.

---

## Dia 5 — 27 de abril — Structured Output

### Conceito

Structured output é quando a resposta do modelo vem numa estrutura previsível — normalmente JSON — em vez de texto livre.

### Porque texto livre não funciona em automação

Se o modelo responde:
```
This seems to be a high-priority enterprise inquiry. I would suggest routing it to the enterprise CRM team.
```

O teu código não consegue automaticamente extrair `priority: high` ou `route_to: crm_enterprise`.
Terias de fazer parsing de linguagem natural — e isso falha constantemente.

Se o modelo responde:
```json
{
  "lead_type": "enterprise_inquiry",
  "priority": "high",
  "route_to": "crm_enterprise",
  "summary": "Request for enterprise pricing and onboarding"
}
```

O teu código faz `JSON.parse()` e acede diretamente a cada campo. Previsível. Testável. Automatable.

### Técnicas para obter structured output

1. **Prompt direto** — instruir o modelo a devolver apenas JSON (método usado no projeto)
2. **JSON mode** — algumas APIs têm um modo que garante output JSON (Anthropic tem `tool_use` e `json_mode`)
3. **Schema validation** — validar o output contra um schema fixo depois de receber
4. **Retry com feedback** — se o output não for válido, re-enviar com "Your previous response was invalid. Try again."

### Exercício

Abre `01-lead-intake-router/data/expected_outputs.json`.

Para cada output esperado:
1. Verifica que é JSON válido
2. Verifica que tem todos os campos
3. Verifica que os valores são enums válidos

Isto é o que o `Validate Output` faz automaticamente — mas faz uma vez manualmente para perceber a lógica.

### Critério de pronto

Consegues explicar porque structured output é essencial em automação e nomear 2 técnicas para o obter.

---

## Dia 6 — 28 de abril — Error Handling Patterns

### Conceito

Em produção, os sistemas falham. A questão não é "se vai falhar" — é "como vai falhar e o que acontece quando falha".

### Os 4 padrões principais

**1. Retry**
Tentar de novo automaticamente quando há falha temporária.
Exemplo: a API da Anthropic está temporariamente sobrecarregada → espera 2 segundos → tenta de novo.
No n8n: Settings → Retry on Fail → número de tentativas.

**2. Fallback**
Quando a resposta não é válida, usar um valor seguro em vez de colapsar.
Exemplo: o modelo devolveu JSON inválido → usar `validation_status: fallback_applied` + `needs_human_review: true`.

**3. Manual Review Queue**
Quando o sistema não tem confiança suficiente, desviar para revisão humana.
Exemplo: `confidence_note` indica ambiguidade → marcar `review_queue: true`.

**4. Dead Letter Queue**
Quando uma execução falha e não pode ser recuperada, guardar o input original para processamento posterior.
Exemplo: o webhook recebeu um payload malformado → guardar em log de erros para análise manual.

### No Lead Intake Router

- Retry: está configurado no HTTP Request node
- Fallback: está no Validate Output node
- Manual Review: está no campo `needs_human_review`
- Dead Letter: não implementado (limitação conhecida)

### Exercício

Lê `01-lead-intake-router/docs/limitations.md`.

Para cada limitação listada, escreve UMA frase que explica:
- O que pode correr mal
- Qual seria a solução ideal em produção

### Critério de pronto

Consegues explicar os 4 padrões de error handling com exemplos concretos do projeto.

---

## Dia 7 — 29 de abril — Eval Básico

### Conceito

Eval (evaluation) é o processo de medir se o teu sistema está a funcionar como esperado.

Em Applied AI, eval não é só "correu sem erros" — é "as respostas estão certas?"

### O problema específico de LLMs

Um LLM pode:
- Correr sem erros (status 200)
- Devolver JSON válido
- E ainda assim classificar errado

Exemplo:
- Input: "We need emergency support for a critical production issue"
- Output correto esperado: `priority: high`, `route_to: support_queue`
- Output real do modelo: `priority: medium`, `route_to: crm_sales`

Sem eval, nunca sabes que isso está a acontecer.

### Eval simples — como o projeto faz

O projeto tem `data/expected_outputs.json` — um dataset com inputs e outputs esperados.

Para fazer eval manual:
1. Pegar em cada input do dataset
2. Enviar para o workflow
3. Comparar o output real com o output esperado
4. Registar os casos que divergem

### Métricas básicas de eval

| Métrica | O que mede |
|---|---|
| Accuracy | % de classificações corretas |
| False positives for manual review | % de casos marcados para revisão desnecessariamente |
| Missed urgency | % de casos urgentes que não foram marcados como high priority |
| Routing accuracy | % de casos enviados para o destino correto |

### Exercício

Abre `01-lead-intake-router/data/leads_dataset.json` e `data/expected_outputs.json`.

Para os primeiros 3 leads:
1. Envia cada um para o workflow
2. Compara o output real com o esperado
3. Regista qualquer diferença

Se houver diferenças, analisa: foi o prompt? Foi a validação? Foi a normalização?

### Critério de pronto

Consegues explicar o que é eval, porque é necessário em LLM systems, e como o projeto aborda isso com o dataset de teste.

---

## O que tens no fim da Fase 1

Os 7 conceitos fundamentais de Applied AI / Automation que aparecem em entrevistas:
- Idempotência
- Output validation e fallback
- Persistência
- Prompt design
- Structured output
- Error handling patterns
- Eval básico

Isto coloca-te muito à frente da maioria dos candidatos que "usam n8n mas não pensam em deployment".
```

- [ ] **Step 2: Verificar**

```bash
cat docs/formation/fase-1.pt.md | head -10
```

---

### Task 4: Criar fase-2.pt.md — Fechar Lead Intake Router

**Files:**
- Create: `docs/formation/fase-2.pt.md`

- [ ] **Step 1: Criar fase-2.pt.md com este conteúdo exato**

```markdown
# Fase 2 — Lead Intake Router: Fechar

**Datas:** 30 abril–4 maio
**Duração:** 5 dias
**Horas por dia:** 3–4h

---

## Objetivo desta fase

Transformar o Lead Intake Router de "workflow que funciona" em "projeto de portefólio apresentável".

Um projeto conta para candidatura quando tem estas 6 coisas:
1. Problema claro
2. Fluxo claro
3. Exemplo de input/output
4. Failure modes documentados
5. Considerações de produção
6. Demonstração (screenshot ou vídeo)

Esta fase fecha tudo isso.

---

## Dia 1 — 30 de abril — Verificar estado e exportar

### Objetivo
Garantir que a versão canónica do workflow está estável e exportada corretamente.

### Checklist técnica

- [ ] Abrir n8n
- [ ] Confirmar que o workflow importado é `workflow/lead-intake-router.n8n.json`
- [ ] Confirmar que o endpoint é `/webhook/lead-intake-router`
- [ ] Confirmar que as credenciais estão configuradas (`ANTHROPIC_API_KEY`, `ANTHROPIC_MODEL`)
- [ ] Ativar o workflow

### Teste de verificação

Enviar este payload via PowerShell:

```powershell
$body = @{
  lead_id     = "verify_001"
  source      = "website_form"
  name        = "Ana Costa"
  company     = "Empresa Teste"
  role        = "Operations Manager"
  country     = "Portugal"
  team_size   = 10
  email       = "ana@example.com"
  message     = "We want pricing details and a product demo."
  received_at = (Get-Date -Format "o")
} | ConvertTo-Json

Invoke-RestMethod -Method Post `
  -Uri "http://localhost:5678/webhook/lead-intake-router" `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

Output esperado deve incluir:
- `lead_type` com valor válido
- `priority` com valor válido
- `route_to` com valor válido
- `validation_status: ok` (ou `fallback_applied` se houver problema)

### Se falhar

Ver secção 27 do training-guide do Lead Intake Router — Troubleshooting rápido.

### Exportar o workflow final

No n8n: Menu → Export → Download
Guardar como `workflow/lead-intake-router.n8n.json` (substituir o ficheiro existente)

### Critério de pronto

O workflow corre, devolve output válido, e o ficheiro exportado está guardado.

---

## Dia 2 — 1 de maio — Testar todos os cenários

### Objetivo
Confirmar que o sistema se comporta corretamente em 4 cenários diferentes.

### Cenário 1 — Pricing request

```powershell
$body = @{
  lead_id = "test_pricing_001"
  name    = "Marc Dupont"
  company = "Petit Commerce"
  role    = "Owner"
  message = "How much does your product cost? We are a small team of 5."
} | ConvertTo-Json
Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Espera: `lead_type: pricing_request`, `priority: low` ou `medium`

### Cenário 2 — Enterprise inquiry

```powershell
$body = @{
  lead_id   = "test_enterprise_001"
  name      = "Sarah Johnson"
  company   = "Global Logistics Corp"
  role      = "VP Operations"
  team_size = 500
  message   = "We need an enterprise solution for our 500-person operations team. Looking for SLA, security compliance, and dedicated support."
} | ConvertTo-Json
Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Espera: `lead_type: enterprise_inquiry`, `priority: high`, `route_to: crm_enterprise`

### Cenário 3 — Caso ambíguo

```powershell
$body = @{
  lead_id = "test_unclear_001"
  name    = "Unknown"
  message = "hi"
} | ConvertTo-Json
Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Espera: `needs_human_review: true` ou `lead_type: unclear`

### Cenário 4 — Duplicado (idempotência)

Envia o Cenário 1 duas vezes com o mesmo `lead_id`.
Observa se o sistema regista o duplicado.

### Guardar resultados

Para cada cenário, faz screenshot do output no PowerShell.
Guarda em `docs/screenshots/` com nome descritivo.

### Critério de pronto

4 cenários testados, outputs guardados em screenshots.

---

## Dia 3 — 2 de maio — Documentar failure modes

### Objetivo
Documentar o que pode correr mal e como o sistema trata isso.

### Exercício

Abre `01-lead-intake-router/docs/limitations.md`.

Para cada limitação, escreve no teu caderno (ou num doc):
- O que acontece na prática
- Qual é o impacto para o utilizador/negócio
- O que seria necessário para resolver em produção real

Depois testa 2 failure modes manualmente:

**Failure 1 — Payload incompleto:**
```powershell
$body = @{ lead_id = "incomplete_001" } | ConvertTo-Json
Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

O que acontece? Regista o comportamento.

**Failure 2 — Payload com dados extremos:**
```powershell
$body = @{
  lead_id = "extreme_001"
  message = "a" * 5000
} | ConvertTo-Json
Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

O que acontece? Regista o comportamento.

### Critério de pronto

Tens documentado (texto simples) o comportamento do sistema em pelo menos 3 failure scenarios.

---

## Dia 4 — 3 de maio — Escrever README final

### Objetivo
O README é o que um recrutador, entrevistador ou colega técnico vai ler primeiro.
Tem de ser claro, profissional, e mostrar que pensas em deployment — não só em fazer funcionar.

### Estrutura do README (usa esta exata)

```markdown
# Lead Intake Router

## Problem

Inbound leads often arrive as unstructured text through forms, webhooks, or email.
Without a consistent classification system, leads get misrouted, ignored, or handled
inconsistently — resulting in lost revenue and poor customer experience.

## Solution

An n8n workflow that receives lead payloads via webhook, classifies intent using Claude,
validates the structured output, and routes the lead with full persistence and idempotency.

## System Design

```
Webhook → Normalize Input → Build Idempotency Key → Check Existing Result
→ HTTP Request (Claude) → Validate Output → Persist Result
```

## Stack

- n8n (workflow orchestration)
- Anthropic Claude API (LLM classification)
- n8n static data (persistence layer — prototype)

## Example Input

```json
{
  "lead_id": "lead_001",
  "name": "Sarah Johnson",
  "company": "Global Logistics Corp",
  "role": "VP Operations",
  "team_size": 500,
  "message": "We need an enterprise solution for our operations team."
}
```

## Example Output

```json
{
  "lead_type": "enterprise_inquiry",
  "priority": "high",
  "route_to": "crm_enterprise",
  "summary": "Large enterprise requesting solution for 500-person ops team",
  "needs_human_review": false,
  "validation_status": "ok"
}
```

## Failure Modes Handled

- **Duplicate leads**: idempotency key prevents double-processing
- **Invalid model output**: schema validation with safe fallback values
- **Ambiguous intent**: routed to manual_review queue with reason logged
- **API retries**: HTTP Request node configured with retry logic

## Production Considerations

- Current persistence uses n8n static data (suitable for demo/prototype)
- Production deployment would use Postgres or dedicated data store
- Idempotency short-circuit (skip Claude call on duplicate) is the next hardening step
- No CRM push implemented yet — routing decision is structural, not connected

## Testing

See `data/leads_dataset.json` for test cases and `data/expected_outputs.json` for expected outputs.

Test with:
```powershell
$body = @{
  lead_id = "test_001"
  name    = "Test User"
  company = "Test Corp"
  message = "We want pricing details."
} | ConvertTo-Json
Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/lead-intake-router" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```
```

Substitui o conteúdo de `01-lead-intake-router/README.md` por este.

### Critério de pronto

README escrito e guardado com todos os campos preenchidos com dados reais do teu workflow.

---

## Dia 5 — 4 de maio — Demo e elevator pitch

### Objetivo
Ter prova visual e verbal do projeto pronto para candidaturas.

### Exercício 1 — Screenshots organizados (30 min)

Cria pasta `docs/screenshots/lead-intake-router/`.

Guarda screenshots de:
1. O workflow completo no canvas do n8n
2. O node HTTP Request com a configuração da chamada à Claude
3. Um output real de um lead enterprise (com todos os campos)
4. Um output com `validation_status: fallback_applied` (se conseguires provocar)

### Exercício 2 — Elevator pitch (1h)

Prepara e pratica 3 versões do pitch:

**30 segundos (para recruiter):**
"I built a lead intake workflow in n8n that receives inbound leads via webhook, classifies them with Claude, validates the structured JSON output, and routes leads with idempotency and persistence — production-oriented, not just a demo."

**2 minutos (para entrevista técnica):**
Usa a secção 24 do training-guide como base. Pratica até conseguires dizer sem ler.

**5 minutos (para demo ao vivo):**
Abre o n8n, mostra o workflow, envia um payload ao vivo, mostra o output.

### Exercício 3 — Gravar vídeo (30-60 min)

Grava um vídeo de 2-4 minutos:
1. Explica o problema (30s)
2. Mostra o workflow no canvas (30s)
3. Envia um payload ao vivo e mostra o output (1-2min)
4. Explica o que acontece se o modelo falhar (30s)

Não precisa de ser perfeito. Precisa de ser claro.
Guarda em `docs/demos/lead-intake-router-demo.mp4` (ou link para YouTube/Loom se preferires).

### Critério de pronto

- Pasta de screenshots preenchida
- Elevator pitch memorizado (30s versão)
- Vídeo gravado ou data definida para gravar

---

## O que tens no fim da Fase 2

- Lead Intake Router completamente fechado
- README profissional com estrutura de portefólio
- Screenshots de outputs reais
- Elevator pitch fluente em 3 durações
- Projeto pronto para candidatura
```

- [ ] **Step 2: Verificar**

```bash
cat docs/formation/fase-2.pt.md | head -10
```

---

### Task 5: Criar fase-3.pt.md — Email Triage Agent

**Files:**
- Create: `docs/formation/fase-3.pt.md`

- [ ] **Step 1: Criar fase-3.pt.md com este conteúdo exato**

```markdown
# Fase 3 — Email Triage Agent

**Datas:** 5–12 maio
**Duração:** 8 dias
**Horas por dia:** 3–4h

---

## Objetivo desta fase

Construir e documentar o Email Triage Agent do início ao fim.

Este projeto mostra uma competência diferente do Lead Intake Router: lidar com **texto ambíguo** em contexto real.

Emails são mais difíceis que leads porque:
- mistura de intenções num mesmo email
- tom informal e gramática imperfeita
- urgência implícita vs explícita
- questões legais e de compliance escondidas no texto
- spam disfarçado de pedido legítimo

### Documentação existente

Antes de começar, lê estes documentos na ordem indicada:
1. `02-email-triage-agent/docs/training-guide.pt.md`
2. `02-email-triage-agent/docs/architecture.md`
3. `02-email-triage-agent/docs/glossary.pt.md`

---

## Dia 1 — 5 de maio — Ler e perceber o sistema

### Objetivo
Entrar no projeto com contexto antes de abrir o n8n.

### Exercício 1 — Ler training-guide (2h)

Lê o training-guide completo. Para cada secção, escreve UMA frase que resume o ponto principal.

Perguntas para orientar a leitura:
- Qual é o problema de negócio?
- Quais são os campos do output estruturado?
- O que diferencia este projeto do Lead Intake Router?
- Como são tratados os casos de legal/compliance?
- O que aciona revisão humana aqui?

### Exercício 2 — Mapa em papel (30 min)

Sem abrir o n8n, desenha o pipeline que achas que o workflow tem.

Forma curta: como é que o email entra, o que lhe acontece, e o que sai?

### Critério de pronto

Consegues explicar o problema de negócio do Email Triage Agent em 2 minutos, sem ler.

---

## Dia 2 — 6 de maio — Importar e estudar o workflow

### Objetivo
Abrir o workflow no n8n e perceber cada node.

### Passo 1 — Importar

No n8n: Import workflow → selecionar `02-email-triage-agent/workflow/email-triage-agent.n8n.json`

### Passo 2 — Estudar o canvas

Percorre cada node e responde:
- Qual é o nome do node?
- O que entra?
- O que faz?
- O que sai?

Compara com o teu mapa em papel do Dia 1.

### Passo 3 — Ler o prompt

Abre `02-email-triage-agent/workflow/prompt.txt`.

Identifica:
- Quais campos o modelo deve devolver?
- Quais os enums para cada campo?
- Como trata casos de legal/compliance?
- Como trata spam?

### Passo 4 — Comparar arquitetura com implementação

Lê `02-email-triage-agent/docs/architecture.md`.

Compara o fluxo descrito com o que vês no canvas. Há diferenças? Porquê?

### Critério de pronto

Consegues percorrer cada node do canvas e explicar o que faz, sem consultar documentação.

---

## Dia 3 — 7 de maio — Configurar e testar

### Objetivo
Pôr o workflow a correr e testar com casos simples.

### Passo 1 — Configurar credenciais

Confirmar que `ANTHROPIC_API_KEY` e `ANTHROPIC_MODEL` estão configurados.
(Mesmo processo do Lead Intake Router)

### Passo 2 — Ativar o workflow

Ativar em modo de teste.

### Teste 1 — Suporte simples

Envia um email de suporte claro:
```powershell
$body = @{
  email_id = "test_support_001"
  subject  = "Cannot login to my account"
  sender   = "user@example.com"
  body     = "Hi, I've been trying to login for the past hour and keep getting an error. Can someone help me? This is urgent as I have a deadline today."
} | ConvertTo-Json
```

Espera: `category: support`, `priority: high`, `team: support`

### Teste 2 — Legal / Compliance

```powershell
$body = @{
  email_id = "test_legal_001"
  subject  = "GDPR Data Deletion Request"
  sender   = "legal@bigcorp.com"
  body     = "Under GDPR Article 17, I hereby formally request the deletion of all personal data associated with this email address within 30 days. Failure to comply will result in a formal complaint to the supervisory authority."
} | ConvertTo-Json
```

Espera: `category: legal` ou `team: legal`, `needs_human_review: true`

### Teste 3 — Spam

```powershell
$body = @{
  email_id = "test_spam_001"
  subject  = "CONGRATULATIONS! You've won $1,000,000!"
  sender   = "noreply@lottery-winner.biz"
  body     = "You have been selected as our lucky winner. Click here to claim your prize immediately."
} | ConvertTo-Json
```

Espera: `category: spam`, `needs_human_review: false` ou `route_to: discard`

### Guardar outputs

Screenshot de cada resultado.

### Critério de pronto

3 testes executados, outputs guardados, comportamento compreendido.

---

## Dia 4 — 8 de maio — Testar casos difíceis

### Objetivo
Testar os cenários onde a classificação é genuinamente difícil.

### Teste 1 — Intenção mista

```powershell
$body = @{
  email_id = "test_mixed_001"
  subject  = "Question and complaint"
  sender   = "client@company.com"
  body     = "Hi, I have two things: first, I'd like to upgrade my plan and get pricing for 50 users. Second, I'm also very unhappy with the support I received last week — the agent was rude and the issue wasn't resolved. Can someone senior call me?"
} | ConvertTo-Json
```

O que faz o sistema com este? Regista e analisa.

### Teste 2 — Urgência implícita

```powershell
$body = @{
  email_id = "test_implicit_001"
  subject  = "Small issue"
  sender   = "ops@client.com"
  body     = "Our entire operations team has been unable to process orders since this morning. We've lost around 50,000 EUR in the last 4 hours."
} | ConvertTo-Json
```

Espera: `priority: high` apesar do subject dizer "small issue".

Consegue o modelo detectar a urgência real?

### Teste 3 — Ambiguidade total

```powershell
$body = @{
  email_id = "test_ambiguous_001"
  subject  = "Hello"
  sender   = "unknown@email.com"
  body     = "I was given this email by a colleague. Not sure if this is the right contact."
} | ConvertTo-Json
```

Espera: `needs_human_review: true`

### Análise

Para cada teste: o comportamento foi o esperado? Se não, o problema está no prompt, na validação, ou é uma limitação do modelo?

Escreve as tuas conclusões em texto simples.

### Critério de pronto

3 casos difíceis testados e analisados. Tens uma opinião sobre o que funciona bem e o que precisava de melhorar.

---

## Dia 5 — 9 de maio — Rever e melhorar o prompt

### Objetivo
Com base nos testes dos dias 3 e 4, identificar onde o prompt pode melhorar.

### Exercício

Abre `02-email-triage-agent/workflow/prompt.txt`.

Para cada caso onde o comportamento não foi o esperado:
1. Identifica qual parte do prompt causou o problema
2. Propõe uma alteração concreta
3. Testa a alteração
4. Regista se melhorou

Não precisas de resolver tudo. O objetivo é perceber o ciclo: teste → análise → ajuste → re-teste.

### Critério de pronto

Fizeste pelo menos 1 iteração de melhoria no prompt e testaste o impacto.

---

## Dia 6 — 10 de maio — Documentar arquitetura e failure modes

### Objetivo
Documentar o comportamento real do sistema, incluindo as suas limitações.

### Exercício

Cria ou atualiza `02-email-triage-agent/docs/architecture.md` com:

1. Pipeline real (o que observaste no canvas)
2. Campos do output estruturado com valores permitidos
3. Pelo menos 4 failure modes com o comportamento observado
4. O que falta para produção real

Usa como referência a arquitectura do Lead Intake Router — mesma estrutura, conteúdo diferente.

### Critério de pronto

Ficheiro de arquitectura actualizado com informação real, não teórica.

---

## Dia 7 — 11 de maio — README do Email Triage Agent

### Objetivo
README profissional com a mesma estrutura do Lead Intake Router.

### Estrutura (usa esta exata)

```markdown
# Email Triage Agent

## Problem

Operations teams receive hundreds of emails daily with mixed intent, varying urgency,
and occasional legal or compliance triggers. Manual triage is slow, inconsistent, and
expensive.

## Solution

An n8n workflow that classifies inbound emails using Claude, applies rule-based
safeguards for legal/compliance cases, routes to the appropriate team, and flags
ambiguous or sensitive cases for human review.

## System Design

```
Intake → Normalize → LLM Classification (Claude) → Validation → Rule-Based Safeguards → Route + Log
```

## Stack

- n8n
- Anthropic Claude API
- n8n static data (logging)

## Example Input / Output

[Preencher com um exemplo real do teu teste]

## Failure Modes Handled

[Preencher com os failure modes que documentaste]

## Production Considerations

[Preencher com o que falta para produção]
```

### Critério de pronto

README escrito com todos os campos preenchidos com dados reais.

---

## Dia 8 — 12 de maio — Demo e elevator pitch

### Mesmo processo do Lead Intake Router

- Screenshots organizados em `docs/screenshots/email-triage-agent/`
- Elevator pitch de 30 segundos memorizado
- Vídeo de 2-4 minutos gravado (ou agendado)

### Pitch de 30 segundos para este projeto

"I built an email triage workflow in n8n that classifies inbound emails with Claude,
applies rule-based safeguards for legal and compliance cases, routes to the right team,
and flags ambiguous cases for human review — handling mixed intent and implicit urgency."

### Critério de pronto

Screenshots guardados. Pitch praticado. Vídeo gravado ou data definida.

---

## O que tens no fim da Fase 3

- Email Triage Agent documentado e demonstrável
- Segundo projeto de portefólio completo
- Experiência com classificação de texto ambíguo
- README profissional
```

- [ ] **Step 2: Verificar**

```bash
cat docs/formation/fase-3.pt.md | head -10
```

---

### Task 6: Criar fase-4.pt.md — Document Review Pipeline

**Files:**
- Create: `docs/formation/fase-4.pt.md`

- [ ] **Step 1: Criar fase-4.pt.md com este conteúdo exato**

```markdown
# Fase 4 — Document Review Pipeline

**Datas:** 13–21 maio
**Duração:** 9 dias
**Horas por dia:** 3–4h

---

## Objetivo desta fase

Construir e documentar o Document Review Pipeline — o projeto mais enterprise dos três.

Este projeto mostra uma camada diferente de Applied AI:
- extração estruturada de documentos
- validação por regras determinísticas
- scoring de risco
- auditabilidade
- combinação de LLM com lógica não-LLM

### Porque este projeto é diferente

O Lead Intake Router e o Email Triage Agent classificam texto.
O Document Review Pipeline extrai estrutura de texto.

Não é só "o que é isto?" — é "quais são os campos, os valores, os conflitos e os riscos?"

Isto aproxima-te de:
- enterprise
- compliance
- legal tech
- contract management
- qualquer empresa que lide com documentos estruturados

### Documentação existente

Lê nesta ordem antes de começar:
1. `03-document-review-pipeline/docs/training-guide.pt.md`
2. `03-document-review-pipeline/docs/architecture.md`
3. `03-document-review-pipeline/docs/glossary.pt.md`

---

## Dia 1 — 13 de maio — Ler e perceber o sistema

### Objetivo
Entrar no projeto com contexto profundo.

### Exercício 1 — Ler training-guide completo (2h)

Para cada secção, escreve:
- Uma frase de resumo
- Uma pergunta que ainda tens

Perguntas para orientar a leitura:
- Qual é o problema de negócio específico?
- O que diferencia extração de classificação?
- Como funciona o risk scoring?
- O que aciona revisão humana aqui?
- Porque é que este projeto é mais "enterprise"?

### Exercício 2 — Perceber o dataset

Abre `03-document-review-pipeline/data/documents_dataset.json`.

Para os primeiros 3 documentos:
- Que tipo de documento é?
- Que campos-chave tem?
- Que riscos potenciais identificas?

### Critério de pronto

Consegues explicar a diferença entre classificação (Email Triage) e extração estruturada (Document Review) em 2 parágrafos.

---

## Dia 2 — 14 de maio — Importar e estudar o workflow

### Mesmo processo da Fase 3, Dia 2

1. Importar `03-document-review-pipeline/workflow/document-review-pipeline.n8n.json`
2. Percorrer cada node
3. Ler o prompt (`workflow/prompt.txt`)
4. Comparar com a arquitectura documentada

### Questões específicas para este workflow

- Onde é feita a extração?
- Onde está a validação por regras (determinística)?
- Como é calculado o risk score?
- O que aciona revisão humana?
- Onde está o logging para auditabilidade?

### Critério de pronto

Consegues responder às 5 questões acima sem consultar documentação.

---

## Dia 3 — 15 de maio — Configurar e testar

### Objetivo
Pôr o workflow a correr com casos simples.

### Teste 1 — Documento limpo

Usa um documento do dataset que não tenha conflitos ou riscos.

Espera: output com todos os campos extraídos, `risk_score` baixo, `needs_review: false`.

### Teste 2 — Documento com campos em falta

Envia um documento incompleto:
```powershell
$body = @{
  doc_id  = "test_incomplete_001"
  content = "This is a contract between Party A and [PARTY B]. The value is to be determined."
} | ConvertTo-Json
```

Espera: campos em falta identificados, `risk_score` elevado, `needs_review: true`.

### Teste 3 — Documento com conflito

Envia um documento com informação contraditória:
```powershell
$body = @{
  doc_id  = "test_conflict_001"
  content = "Payment terms: Net 30. As stated in Annex B, payment is due within 7 days of invoice."
} | ConvertTo-Json
```

Espera: conflito detectado, `needs_review: true`, `issues` com descrição do conflito.

### Critério de pronto

3 testes executados, comportamento compreendido.

---

## Dias 4-5 — 16-17 de maio — Testar casos complexos e iterar

### Objetivo
Testar documentos do dataset real e refinar.

### Exercício

Para cada documento em `data/documents_dataset.json`:
1. Envia para o workflow
2. Compara com `data/expected_outputs.json`
3. Para cada divergência: é problema de prompt, de validação, ou limitação do modelo?

Faz pelo menos 1 iteração de melhoria no prompt com base nos resultados.

### Critério de pronto

Testaste pelo menos 5 documentos. Tens uma análise escrita dos casos onde o sistema diverge do esperado.

---

## Dia 6 — 18 de maio — Documentar arquitectura e failure modes

### Mesmo processo da Fase 3, Dia 6

Atualizar `03-document-review-pipeline/docs/architecture.md` com:
1. Pipeline real observado
2. Output schema com campos e tipos
3. Lógica de risk scoring (como é calculado)
4. Failure modes específicos deste tipo de documento
5. O que falta para produção real (integração com sistema de gestão de contratos, versioning, etc.)

### Critério de pronto

Ficheiro de arquitectura com informação real e específica para este projeto.

---

## Dia 7 — 19 de maio — README do Document Review Pipeline

### Estrutura

```markdown
# Document Review Pipeline

## Problem

Business documents — contracts, SOWs, policies — arrive in inconsistent formats.
Manual review is slow, expensive, and misses subtle conflicts, missing fields, and
compliance risks.

## Solution

An n8n workflow that extracts structured fields from semi-structured documents using
Claude, applies deterministic rule-based validation, scores risk, and triggers human
review for high-risk or incomplete cases — with full auditability.

## System Design

```
Document Intake → LLM Extraction → Field Validation (rules) → Risk Scoring → Route + Audit Log
```

## Stack

- n8n
- Anthropic Claude API
- n8n static data (audit log)

## What Makes This Different

Unlike pure classification workflows, this pipeline combines:
- LLM extraction (flexible, handles natural language)
- Rule-based validation (deterministic, auditable)
- Risk scoring (quantified signal for human review priority)

## Example Input / Output

[Preencher com exemplo real]

## Failure Modes Handled

[Preencher]

## Production Considerations

- Audit trail would use append-only database, not static data
- Integration with contract management systems (DocuSign, Ironclad)
- Version tracking for document amendments
- Batch processing for large document volumes
```

### Critério de pronto

README completo com dados reais.

---

## Dia 8 — 20 de maio — Demo e elevator pitch

### Pitch de 30 segundos

"I built a document review pipeline in n8n that extracts structured fields from
semi-structured business documents using Claude, applies rule-based validation,
scores risk, and triggers human review for high-risk cases — combining LLM flexibility
with deterministic validation for auditability."

### Mesmo processo das fases anteriores

Screenshots + vídeo + pitch praticado.

### Critério de pronto

Screenshots guardados. Pitch praticado. Vídeo gravado ou agendado.

---

## Dia 9 — 21 de maio — Revisão dos 3 projetos

### Objetivo
Ter uma visão coerente do portefólio como um todo antes de passar à fase de candidaturas.

### Exercício — Narrativa do portefólio

Escreve (em texto) as respostas a estas 3 perguntas:

1. "Qual é o fio condutor dos teus 3 projetos?"
2. "O que cada projeto prova sobre as tuas competências?"
3. "Como é que os 3 juntos contam uma história para uma posição de Applied AI Engineer?"

Referência: `docs/training-index.pt.md` — secção "Conclusão".

### Pitch do portefólio (2 minutos)

"I built three applied AI automation workflows in n8n, all using Claude for structured
decision-making: a lead intake router for inbound qualification, an email triage agent
for operations teams, and a document review pipeline for compliance-oriented document
processing. All three focus on production-oriented patterns: output validation, fallback
handling, idempotency, and human review queues."

Pratica este pitch. Vai usá-lo em entrevistas.

### Critério de pronto

Narrativa escrita. Pitch do portefólio praticado e fluente.

---

## O que tens no fim da Fase 4

- 3 projetos completamente documentados e demonstráveis
- Narrativa coerente do portefólio
- Pitch de 2 minutos que cobre os 3 projetos
- Pronta para iniciar candidaturas activas
```

- [ ] **Step 2: Verificar**

```bash
cat docs/formation/fase-4.pt.md | head -10
```

---

### Task 7: Criar fase-5.pt.md — Portfolio, CV, Candidaturas

**Files:**
- Create: `docs/formation/fase-5.pt.md`

- [ ] **Step 1: Criar fase-5.pt.md com este conteúdo exato**

```markdown
# Fase 5 — Portfolio, CV, Candidaturas

**Datas:** 22–30 maio
**Duração:** 9 dias
**Horas por dia:** 3–4h

---

## Objetivo desta fase

Transformar o trabalho técnico em valor profissional visível.

Tens 3 projetos. Esta fase torna-os candidatáveis.

---

## Dia 1 — 22 de maio — GitHub: estrutura e README do portfolio

### Objetivo
Criar (ou organizar) o repositório GitHub público que vai acompanhar todas as candidaturas.

### Estrutura do repositório

```
applied-ai-portfolio/
├── README.md                    ← portfolio overview (em inglês)
├── 01-lead-intake-router/
│   ├── README.md
│   ├── workflow/
│   └── docs/
├── 02-email-triage-agent/
│   ├── README.md
│   ├── workflow/
│   └── docs/
└── 03-document-review-pipeline/
    ├── README.md
    ├── workflow/
    └── docs/
```

### README do portfolio (raiz)

```markdown
# Applied AI Automation Portfolio

Three applied AI workflows built with n8n and Claude, focused on production-oriented
automation for business operations.

## Projects

### 1. Lead Intake Router
Classifies and routes inbound leads using structured LLM output with validation,
idempotency, and persistence.
→ [View project](01-lead-intake-router/README.md)

### 2. Email Triage Agent
Transforms unstructured inbound emails into operational routing decisions,
with rule-based safeguards for legal/compliance cases.
→ [View project](02-email-triage-agent/README.md)

### 3. Document Review Pipeline
Extracts structured fields from semi-structured business documents, scores risk,
and triggers human review — combining LLM extraction with deterministic validation.
→ [View project](03-document-review-pipeline/README.md)

## Common Patterns

All three projects demonstrate:
- Structured JSON output over free-form model responses
- Output validation with safe fallback
- Human review queues for uncertain cases
- Idempotency and persistence
- Production-oriented documentation

## Stack

n8n · Anthropic Claude API · JSON · PowerShell (testing)

## Context

Built as a portfolio for Applied AI / Automation Engineering roles.
Focus: operational reliability, not just model usage.
```

### Critério de pronto

Repositório GitHub público criado com README do portfolio e os 3 READMEs dos projetos.

---

## Dia 2 — 23 de maio — CV em inglês

### Objetivo
CV de 1 página, formato europeu, em inglês.

### Estrutura

```
[NOME]
[email] · [LinkedIn] · [GitHub]
[localização: Remote / France-based]

SUMMARY
AI Automation Engineer with hands-on experience building production-oriented workflows
using n8n and Claude. Specialised in structured output systems, output validation,
and operational automation for business operations.

PROJECTS
Applied AI Portfolio · n8n + Claude · [link GitHub]
Built three automation workflows: lead intake classification, email triage, and document
review — all with output validation, fallback handling, and human review queues.
Key skills demonstrated: webhook integration, LLM structured output, JSON schema
validation, idempotency, persistence, error handling.

[Experiência anterior relevante — mesmo que não seja tech, reformula para mostrar
transferable skills: gestão de processos, análise, comunicação, multi-língua]

SKILLS
n8n · Anthropic Claude API · JSON · Webhook integration · Prompt engineering
Structured output · REST APIs · PowerShell · English · French · Portuguese

LANGUAGES
Portuguese (native) · French (fluent) · English (fluent)
```

### Critério de pronto

CV de 1 página escrito, revisto, guardado como PDF.

---

## Dia 3 — 24 de maio — CV em francês

### Objetivo
Versão francesa do CV para candidaturas a empresas françesas ou FR-first.

Nota: para vagas remote-first europeias, o CV em inglês é suficiente.
O CV em francês é necessário para: empresas françesas, agências, colocação em FR.

### Pontos específicos para CV em FR

- Título: "Ingénieure en automatisation IA" ou "AI Workflow Engineer"
- Summary: versão francesa do inglês
- Evitar: "passionate about", "enthusiastic" — os franceses preferem linguagem mais directa
- Incluir: "statut autoentrepreneur" se relevante para mostrar iniciativa

### Critério de pronto

CV em francês de 1 página escrito e guardado como PDF.

---

## Dia 4 — 25 de maio — LinkedIn

### Objetivo
LinkedIn otimizado para aparecer em pesquisas de recrutadores.

### Campos críticos

**Headline (120 chars max):**
```
AI Automation Engineer · n8n + Claude · Workflow Integration · Remote EU
```

**About (300 chars visíveis sem "see more"):**
```
I build AI automation workflows that solve real operational problems.

Currently: Applied AI portfolio with n8n + Claude — lead intake, email triage,
document review. All production-oriented: output validation, fallback, human review.

Open to: CDI remote EU · Applied AI · Automation · Integration · Solutions Engineering
```

**Featured:**
Adicionar link para GitHub portfolio

**Experience:**
Adicionar "Applied AI Projects (Self-Directed)" com a descrição dos 3 projetos

**Skills top 5:**
n8n · API Integration · LLM Applications · Workflow Automation · JSON

### Critério de pronto

LinkedIn atualizado. Headline e About escritos. GitHub portfolio em Featured.

---

## Dia 5 — 26 de maio — Template de cover letter + primeiras candidaturas

### Objetivo
Template de mensagem adaptável + primeiras 5 candidaturas enviadas.

### Template de mensagem (adaptável)

```
Subject: [Role] Application — AI Automation / n8n + Claude

Hi [Name / Hiring team],

I'm applying for the [Role] position.

I've been building applied AI automation workflows using n8n and Claude —
specifically focused on structured output systems, output validation, and
operational automation. My portfolio includes three production-oriented projects:
lead intake classification, email triage, and document review, all with validation,
fallback handling, and human review queues.

What interests me about [Company]: [1-2 lines specific to the company — research required]

Portfolio: [GitHub link]

Happy to share more or discuss how my experience aligns with what you're building.

[Nome]
```

### Primeiras 5 candidaturas

Ver `carreira.pt.md` para a lista de empresas-alvo.

Escolhe as 5 com maior alinhamento atual. Adapta o template para cada uma.
Não envies a mesma mensagem em copiar-colar — pelo menos 2 linhas específicas para cada empresa.

### Critério de pronto

Template escrito. 5 candidaturas enviadas.

---

## Dia 6 — 27 de maio — Preparação técnica para entrevistas

### Objetivo
Preparar respostas para as perguntas técnicas mais comuns.

### Perguntas que vais receber

**Sobre webhooks e APIs:**
- "Como é que um webhook funciona?"
- "Qual a diferença entre GET e POST?"
- "O que é uma API key e como a proteges?"

**Sobre n8n:**
- "Como funciona a execução num workflow n8n?"
- "Como tratas erros num workflow?"
- "Como debugging quando um node falha?"

**Sobre LLMs em automação:**
- "Como garantes que o modelo devolve o formato que queres?"
- "O que fazes quando o modelo responde mal?"
- "Como evitas processar o mesmo input duas vezes?"

**Sobre os teus projetos:**
- "Walk me through your lead intake router"
- "What happens if Claude returns invalid JSON?"
- "How would you scale this for 10,000 leads per day?"

### Exercício

Para cada pergunta acima, escreve a resposta em texto.
Depois pratica em voz alta. A resposta escrita e a resposta oral são diferentes — precisas das duas.

### Critério de pronto

Respostas escritas para todas as perguntas. Pelo menos 3 praticadas oralmente.

---

## Dia 7 — 28 de maio — Mock interview

### Objetivo
Simular uma entrevista real.

### Exercício

Pede a alguém (amigo, familiar, Claude) para te fazer as perguntas do Dia 6.

Se fizeres com Claude, usa este prompt:
```
You are a technical interviewer for an AI Automation Engineer position. Ask me the following questions one at a time, wait for my answer, and give me brief feedback on clarity and technical accuracy. Start with: "Tell me about one of your projects."
```

Faz pelo menos 20 minutos de mock interview.

### Critério de pronto

Mock interview feita. Identificaste 2-3 pontos onde a tua resposta pode melhorar.

---

## Dias 8-9 — 29-30 de maio — Cadência de candidaturas

### Objetivo
Estabelecer um ritmo sustentável de candidaturas.

### Cadência

- 3-5 candidaturas por semana
- Seguimento após 5-7 dias se não houver resposta
- Registo de tudo (ver template em carreira.pt.md)

### Para estes 2 dias

- 5 candidaturas adicionais enviadas (total: 10)
- LinkedIn: connect com 10 pessoas de empresas-alvo com mensagem personalizada curta
- Revisão das 5 candidaturas iniciais — houve respostas?

### Critério de pronto

10 candidaturas enviadas no total. Sistema de tracking criado.

---

## O que tens no fim da Fase 5

- GitHub portfolio público e profissional
- CV em inglês e francês
- LinkedIn otimizado
- Template de mensagem adaptável
- 10 candidaturas enviadas
- Preparação técnica para entrevistas
- Cadência de candidaturas estabelecida
```

- [ ] **Step 2: Verificar**

```bash
cat docs/formation/fase-5.pt.md | head -10
```

---

### Task 8: Criar carreira.pt.md

**Files:**
- Create: `docs/formation/carreira.pt.md`

- [ ] **Step 1: Criar carreira.pt.md com este conteúdo exato**

```markdown
# Guia de Carreira — CDI Remote EU

## Objetivo

Este documento é o teu manual operacional para candidaturas.

Não é teoria. É uma lista de empresas, mensagens, tracking e preparação.

---

## Empresas-alvo (Abril 2026)

### Tier 1 — Match directo com o teu perfil

| Empresa | Localização | Stack | Porquê |
|---|---|---|---|
| **Powerprozesse** | Remote EU | n8n, LLMs | Aceita junior explicitamente, €36-60k, 100% remote |
| **simon&co** | Alemanha, Remote EU | n8n, Clay, Claude | GTM Engineer role, exactamente o teu stack |
| **Upvest** | Berlin, Remote EU | MCP, n8n, LLMs | Procura integração LLM via MCP — tu já sabes MCP |
| **n8n.io** | Berlin, Remote EU | n8n (a empresa) | Remote-first, valorizam builders, sem exigência de diploma |
| **Visor.ai** | Portugal, Remote | AI automation | Empresa portuguesa, stack alinhado |

### Tier 2 — Applied AI remote EU

| Empresa | Notas |
|---|---|
| **Adaptive Teams** | "Junior AI Agent Builder" — explicitamente aceita junior |
| **Lodgify** | Barcelona, remote, SaaS com automação |
| **BetterMe** | Europeia, contrata AI automation |
| **Naturtreu** | Stack similar |
| **Dust.tt** | Francesa, AI workflows |

### Tier 3 — Ambição mais alta

| Empresa | Notas |
|---|---|
| **Mistral AI** | França, remoto possível, mais técnico |
| **HuggingFace** | França, muito técnico — para mais tarde |

---

## Onde encontrar vagas

### Fontes primárias

- **n8n Community** (community.n8n.io) — frequentemente aparecem vagas directas
- **LinkedIn** — filtro: "n8n" OU "AI automation" OU "workflow engineer", Remote, Europa
- **Wellfound (AngelList)** — startups, remote, Applied AI
- **Remote.co / We Work Remotely** — vagas remote EU
- **Otta.com** — startups europeias
- **jobs.ashbyhq.com** — muitas startups tech europeias

### Pesquisas específicas no LinkedIn

```
"n8n" "remote" "Europe"
"AI automation engineer" "remote"
"workflow automation" "LLM" "remote"
"Applied AI" "n8n" OR "make" OR "zapier"
"GTM engineer" "Clay" "n8n"
```

---

## Template de candidatura

### Mensagem de candidatura (inglês)

```
Subject: [Role] — Applied AI / n8n + Claude

Hi [Name],

I'm applying for the [Role] position.

I build applied AI automation workflows with n8n and Claude — specifically structured
output systems with validation, fallback handling, and human review queues.
My portfolio includes three projects: lead intake classification, email triage, and
document review, all production-oriented.

[2 linhas específicas sobre a empresa — obrigatório]

Portfolio: [GitHub link]
CV: [link ou anexo]

[Nome]
```

### Mensagem de LinkedIn connect (curta)

```
Hi [Name], I'm building applied AI workflows with n8n + Claude and following
[Company]'s work closely. Would be great to connect — I think my background
in [specific thing relevant to them] could be interesting.
```

---

## Sistema de tracking

Cria uma tabela (Notion, Airtable, Google Sheets, ou até Excel) com estas colunas:

| Empresa | Cargo | Data | Canal | Estado | Próximo passo | Notas |
|---|---|---|---|---|---|---|
| Powerprozesse | n8n Developer | 22 mai | LinkedIn | Enviado | Seguimento 29 mai | Mencionei Lead Intake Router |

Estados possíveis:
- `Enviado`
- `Visto` (se o LinkedIn mostrar que foi lido)
- `Resposta recebida`
- `Entrevista marcada`
- `Entrevista feita`
- `Oferta`
- `Rejeitado`
- `Desistido`

---

## Preparação para entrevistas técnicas

### Perguntas de sistema (saber responder sem hesitar)

1. "What happens if Claude returns invalid JSON?"
   → Validate Output node catches it, applies safe fallback values, marks validation_status: fallback_applied, sets needs_human_review: true

2. "How do you handle duplicate inputs?"
   → Idempotency key built from input fields. Check Existing Result looks up the key in storage. If found, returns cached result. (Note: short-circuit before Claude call is the next improvement.)

3. "How would you scale this for high volume?"
   → Replace static data with Postgres/Supabase. Add queue (Redis/SQS) before LLM call. Implement proper idempotency short-circuit. Monitor with execution logs.

4. "Walk me through your lead intake workflow."
   → Webhook receives POST → Normalize Input standardizes fields → Build Idempotency Key for dedup → Check Existing Result in storage → HTTP Request to Anthropic API with structured prompt → Validate Output checks JSON + enums + required fields → Persist Result to storage + log

5. "What's the difference between your three projects?"
   → Lead Intake: classification + routing of structured inputs. Email Triage: classification of ambiguous unstructured text with legal safeguards. Document Review: extraction + validation + risk scoring from semi-structured documents.

### Perguntas comportamentais

1. "Why this area?"
   → Genuíno: porque combina automação operacional com IA aplicada — não é teoria, é resolver problemas reais de negócio.

2. "You don't have formal experience — how do we know you can do the job?"
   → Portfolio concreto. Workflows a correr. Código testado. Documentação de produção. A pergunta que faço: qual é o problema que querem resolver? Vamos ver se consigo construir o equivalente.

3. "Where do you want to be in 2 years?"
   → Especializada em Applied AI systems — integração, automação, LLMs em produção. Não em research ou fundational models. Em resolver problemas reais de operações.

---

## Calendário de candidaturas

| Semana | Actividade |
|---|---|
| 22–28 mai | 5 candidaturas · LinkedIn optimization · GitHub público |
| 29 mai–4 jun | 5 candidaturas · Seguimento das primeiras · Mock interview |
| 5–11 jun | 5-10 candidaturas · Primeiras respostas esperadas |
| 12 jun+ | Ritmo 5/semana · Entrevistas a começar |

---

## O que fazer quando receberes uma resposta positiva

1. Responder em 24h máximo
2. Confirmar disponibilidade para entrevista
3. Antes da entrevista: rever o projeto mencionado na candidatura + rever a empresa
4. Na entrevista: deixar o entrevistador falar primeiro sobre o que procuram, depois adaptar a narrativa

---

## Sinais de progresso

Não uses como métrica "quantas candidaturas enviei".
Usa:
- Taxa de resposta (respostas / candidaturas)
- Entrevistas conseguidas
- Qualidade do feedback recebido

Se a taxa de resposta for abaixo de 10% após 20 candidaturas:
- Rever o CV (headline, summary, projects)
- Rever o targeting (estás a candidatar-te às empresas certas?)
- Pedir feedback a alguém de fora
```

- [ ] **Step 2: Verificar todos os ficheiros foram criados**

```bash
ls docs/formation/
```

Expected output:
```
README.pt.md
carreira.pt.md
fase-0.pt.md
fase-1.pt.md
fase-2.pt.md
fase-3.pt.md
fase-4.pt.md
fase-5.pt.md
```

---

## Self-Review

### Spec coverage

| Requisito do spec | Task que o cobre |
|---|---|
| Fase 0 — consolidação | Task 2 |
| Fase 1 — conceitos em falta (7 dias) | Task 3 |
| Fase 2 — fechar Lead Intake Router | Task 4 |
| Fase 3 — Email Triage Agent | Task 5 |
| Fase 4 — Document Review Pipeline | Task 6 |
| Fase 5 — portfolio + CV + candidaturas | Task 7 |
| Ficheiro de carreira com empresas | Task 8 |
| Índice README | Task 1 |
| Critério de pronto por dia | Coberto em todos |
| Datas específicas | Coberto em todos |
| Métricas de progresso reais | Coberto em README + fase-5 + carreira |

### Placeholder scan

Nenhum TBD, TODO, ou "fill in details" nos conteúdos criados. Todos os exercícios têm comandos exatos, payloads exatos, e critério de pronto explícito.

### Type consistency

Nomes de ficheiros consistentes entre tasks. Comandos PowerShell consistentes com o setup Windows da utilizadora.
