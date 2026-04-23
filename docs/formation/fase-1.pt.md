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

O teu código faz `JSON.parse()` e acede diretamente a cada campo. Previsível. Testável. Automatizável.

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
