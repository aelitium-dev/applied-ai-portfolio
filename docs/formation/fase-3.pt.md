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

### Documentação existente — ler antes de começar

Na ordem indicada:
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

### Passo 4 — Comparar arquitectura com implementação

Lê `02-email-triage-agent/docs/architecture.md`.

Compara o fluxo descrito com o que vês no canvas. Há diferenças? Porquê?

### Critério de pronto

Consegues percorrer cada node do canvas e explicar o que faz, sem consultar documentação.

---

## Dia 3 — 7 de maio — Configurar e testar

### Objetivo
Pôr o workflow a correr e testar com casos simples.

### Passo 1 — Confirmar credenciais

Confirmar que `ANTHROPIC_API_KEY` e `ANTHROPIC_MODEL` estão configurados (mesmo processo do Lead Intake Router).

### Passo 2 — Ativar

Ativar o workflow em modo de teste.

### Teste 1 — Suporte simples

```powershell
$body = @{
  email_id = "test_support_001"
  subject  = "Cannot login to my account"
  sender   = "user@example.com"
  body     = "Hi, I've been trying to login for the past hour and keep getting an error. Can someone help me? This is urgent as I have a deadline today."
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/email-triage" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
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

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/email-triage" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Espera: `category: legal` ou `team: legal`, `needs_human_review: true`

### Teste 3 — Spam

```powershell
$body = @{
  email_id = "test_spam_001"
  subject  = "CONGRATULATIONS! You've won a prize!"
  sender   = "noreply@lottery-winner.biz"
  body     = "You have been selected as our lucky winner. Click here to claim your prize immediately."
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/email-triage" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Espera: `category: spam`, `needs_human_review: false` ou resultado que indique descarte

### Nota sobre o endpoint

Verifica o endpoint real no node de entrada do workflow — pode ser diferente de `/webhook/email-triage`.
Abre o node de intake no canvas para confirmar o URL exato.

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

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/email-triage" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

O que faz o sistema? Regista e analisa.

### Teste 2 — Urgência implícita

```powershell
$body = @{
  email_id = "test_implicit_001"
  subject  = "Small issue"
  sender   = "ops@client.com"
  body     = "Our entire operations team has been unable to process orders since this morning. We've lost around 50,000 EUR in the last 4 hours."
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/email-triage" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

O modelo detecta a urgência real apesar do subject dizer "Small issue"?

### Teste 3 — Ambiguidade total

```powershell
$body = @{
  email_id = "test_ambiguous_001"
  subject  = "Hello"
  sender   = "unknown@email.com"
  body     = "I was given this email by a colleague. Not sure if this is the right contact."
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/email-triage" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Espera: `needs_human_review: true`

### Análise

Para cada teste: o comportamento foi o esperado?
Se não, o problema está no prompt, na validação, ou é uma limitação do modelo?

Escreve as tuas conclusões em texto simples (3-5 frases por teste).

### Critério de pronto

3 casos difíceis testados e analisados. Tens uma opinião sobre o que funciona bem e o que precisava de melhorar.

---

## Dia 5 — 9 de maio — Iterar o prompt

### Objetivo
Com base nos testes dos dias 3 e 4, fazer pelo menos uma melhoria real ao prompt.

### Exercício

Abre `02-email-triage-agent/workflow/prompt.txt`.

Para cada caso onde o comportamento não foi o esperado:
1. Identifica qual parte do prompt causou o problema
2. Propõe uma alteração concreta (uma instrução adicional, um exemplo, uma clarificação de enum)
3. Testa a alteração
4. Regista se melhorou

### Critério de pronto

Fizeste pelo menos 1 iteração de melhoria no prompt e testaste o impacto. Tens o ciclo completo: teste → análise → ajuste → re-teste.

---

## Dia 6 — 10 de maio — Documentar arquitectura e failure modes

### Objetivo
Documentar o comportamento real do sistema com base nos testes.

### Atualizar `02-email-triage-agent/docs/architecture.md`

Adiciona ou revê:

1. Pipeline real (o que observaste no canvas)
2. Output schema — campos e valores permitidos
3. Pelo menos 4 failure modes com o comportamento observado:
   - O que acontece com email ambíguo?
   - O que acontece com intenção mista?
   - O que acontece com legal/GDPR?
   - O que acontece com spam sofisticado?
4. O que falta para produção real (integração com caixa de correio real, IMAP, etc.)

### Critério de pronto

Ficheiro de arquitectura actualizado com informação real dos teus testes.

---

## Dia 7 — 11 de maio — README do Email Triage Agent

### Objetivo
README profissional com a mesma estrutura do Lead Intake Router.

Substitui o conteúdo de `02-email-triage-agent/README.md`:

```markdown
# Email Triage Agent

## Problem

Operations teams receive emails with mixed intent, varying urgency, and occasional
legal or compliance triggers. Manual triage is slow, inconsistent, and expensive.

## Solution

An n8n workflow that classifies inbound emails using Claude, applies rule-based
safeguards for legal/compliance cases, routes to the appropriate team, and flags
ambiguous or sensitive cases for human review.

## System Design

Intake → Normalize → LLM Classification (Claude) → Validation → Rule-Based Safeguards → Route + Log

## Stack

- n8n
- Anthropic Claude API
- n8n static data (logging)

## Example Input

[colar aqui um dos teus payloads de teste — o mais interessante]

## Example Output

[colar aqui o output real correspondente]

## Failure Modes Handled

- **Mixed intent**: routed to manual_review with reason logged
- **Implicit urgency**: model instructed to detect urgency from content, not just subject
- **Legal/GDPR triggers**: rule-based escalation to legal team, always human review
- **Spam**: classified and discarded without routing to operational teams
- **Ambiguous sender/content**: needs_human_review: true

## Production Considerations

- Current version uses webhook trigger — production would connect to IMAP/Gmail/Outlook
- Storage would move from static data to append-only audit log
- Legal escalation would trigger automated acknowledgement within SLA window
- Volume handling would require queue before LLM call
```

### Critério de pronto

README completo com dados reais dos teus testes.

---

## Dia 8 — 12 de maio — Demo e elevator pitch

### Pitch de 30 segundos

> "I built an email triage workflow in n8n that classifies inbound emails with Claude, applies rule-based safeguards for legal and compliance cases, routes to the right team, and flags ambiguous cases for human review — handling mixed intent and implicit urgency."

### Exercício

- Screenshots organizados em `docs/screenshots/email-triage-agent/`
- Pitch de 30 segundos praticado até fluente
- Vídeo de 2-4 minutos gravado ou agendado

### Critério de pronto

Screenshots guardados. Pitch fluente. Vídeo gravado ou data definida.

---

## O que tens no fim da Fase 3

- Email Triage Agent documentado e demonstrável
- Segundo projeto de portefólio completo
- Experiência com classificação de texto ambíguo
- README profissional
- Dois projetos prontos para candidatura
