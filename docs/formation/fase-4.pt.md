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

### Documentação existente — ler antes de começar

Na ordem indicada:
1. `03-document-review-pipeline/docs/training-guide.pt.md`
2. `03-document-review-pipeline/docs/architecture.md`
3. `03-document-review-pipeline/docs/glossary.pt.md`

---

## Dia 1 — 13 de maio — Ler e perceber o sistema

### Objetivo
Entrar no projeto com contexto profundo antes de abrir o n8n.

### Exercício 1 — Ler training-guide completo (2h)

Para cada secção principal, escreve:
- Uma frase de resumo
- Uma pergunta que ainda tens

Perguntas para orientar a leitura:
- Qual é o problema de negócio específico?
- O que diferencia extração de classificação?
- Como funciona o risk scoring?
- O que aciona revisão humana aqui?
- Porque é que este projeto é descrito como mais "enterprise"?

### Exercício 2 — Perceber o dataset

Abre `03-document-review-pipeline/data/documents_dataset.json`.

Para os primeiros 3 documentos:
- Que tipo de documento é?
- Que campos-chave tem?
- Que riscos potenciais identificas?

### Exercício 3 — Diferença conceptual

Escreve 2 parágrafos que explicam a diferença entre:
- Classificação (o que o Lead Intake Router e o Email Triage Agent fazem)
- Extração estruturada (o que este projeto faz)

Usa exemplos concretos.

### Critério de pronto

Consegues explicar a diferença entre classificação e extração estruturada com exemplos concretos.

---

## Dia 2 — 14 de maio — Importar e estudar o workflow

### Objetivo
Abrir o workflow no n8n e perceber cada node.

### Passo 1 — Importar

No n8n: Import workflow → selecionar `03-document-review-pipeline/workflow/document-review-pipeline.n8n.json`

### Passo 2 — Estudar o canvas

Percorre cada node e responde:
- Qual é o nome?
- O que entra?
- O que faz?
- O que sai?

### Passo 3 — Ler o prompt

Abre `03-document-review-pipeline/workflow/prompt.txt`.

Identifica:
- Quais campos o modelo deve extrair?
- Como é descrito o risk scoring no prompt?
- Que instruções existem para conflitos ou campos em falta?

### Passo 4 — Questões específicas para este workflow

Tenta responder sem consultar documentação:
- Onde é feita a extração?
- Onde está a validação por regras (determinística)?
- Como é calculado o risk score?
- O que aciona revisão humana?
- Onde está o logging para auditabilidade?

### Critério de pronto

Consegues responder às 5 questões acima. Para as que não consegues, anota e lê a arquitectura.

---

## Dia 3 — 15 de maio — Configurar e testar

### Objetivo
Pôr o workflow a correr com os primeiros casos.

### Confirmar credenciais e ativar

Mesmo processo das fases anteriores.

### Teste 1 — Documento limpo

Usa um documento do dataset sem conflitos ou campos em falta.

Espera: output com todos os campos extraídos, `risk_score` baixo, `needs_review: false`.

### Teste 2 — Documento com campos em falta

```powershell
$body = @{
  doc_id  = "test_incomplete_001"
  type    = "contract"
  content = "This is a service agreement between Company A and [TO BE DEFINED]. The total value is to be confirmed. Duration: 12 months from signing."
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/document-review" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Verifica o endpoint real no node de intake antes de enviar.

Espera: campos em falta identificados, `risk_score` elevado, `needs_review: true`.

### Teste 3 — Documento com conflito

```powershell
$body = @{
  doc_id  = "test_conflict_001"
  type    = "contract"
  content = "Payment terms: Net 30 days from invoice date. As specified in Annex B, all payments are due within 7 calendar days. Late payments incur 2% monthly interest."
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "http://localhost:5678/webhook/document-review" -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

Espera: conflito detectado nos payment terms, `needs_review: true`, `issues` com descrição do conflito.

### Guardar outputs

Screenshot de cada resultado.

### Critério de pronto

3 testes executados, comportamento compreendido e documentado.

---

## Dias 4–5 — 16–17 de maio — Testar documentos do dataset real

### Objetivo
Testar o dataset completo e comparar com expected outputs.

### Exercício

Para cada documento em `data/documents_dataset.json`:
1. Envia para o workflow
2. Compara com `data/expected_outputs.json`
3. Para cada divergência: é problema de prompt, de validação, ou limitação do modelo?

Regista os resultados numa tabela simples:

| doc_id | Campo divergente | Output esperado | Output real | Causa provável |
|---|---|---|---|---|

### Iteração

Com base nos resultados, faz pelo menos 1 melhoria ao prompt.

Testa o impacto.

### Critério de pronto

Testaste pelo menos 5 documentos. Tens uma análise escrita das divergências e fizeste 1 iteração de melhoria.

---

## Dia 6 — 18 de maio — Documentar arquitectura e failure modes

### Objetivo
Atualizar a documentação com o que realmente observaste.

### Atualizar `03-document-review-pipeline/docs/architecture.md`

1. Pipeline real observado no canvas
2. Output schema: campos extraídos, tipos, risk score (como é calculado)
3. Lógica de validação determinística (o que as regras verificam além do LLM)
4. Pelo menos 4 failure modes com comportamento observado:
   - Campos em falta no documento
   - Conflito entre secções
   - Documento fora do formato esperado
   - Risk score limiar para revisão humana
5. O que falta para produção real

### O que falta para produção real — exemplos a incluir

- Integração com sistemas de gestão de contratos (DocuSign, Ironclad, Notion)
- Versioning para documentos com emendas
- Audit trail em base de dados append-only (não static data)
- Processamento em lote para volumes elevados
- Interface de revisão para o revisor humano

### Critério de pronto

Ficheiro de arquitectura com informação real e específica para este projeto.

---

## Dia 7 — 19 de maio — README do Document Review Pipeline

Substitui o conteúdo de `03-document-review-pipeline/README.md`:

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

Document Intake → LLM Extraction → Field Validation (rules) → Risk Scoring → Route + Audit Log

## Stack

- n8n
- Anthropic Claude API
- n8n static data (audit log)

## What Makes This Different

Unlike pure classification workflows, this pipeline combines:
- LLM extraction (flexible, handles natural language variation)
- Rule-based validation (deterministic, auditable, independent of model)
- Risk scoring (quantified signal for human review prioritisation)

## Example Input

[colar aqui um documento do dataset — escolher o mais interessante]

## Example Output

[colar aqui o output real correspondente]

## Failure Modes Handled

- **Missing fields**: detected and flagged with field-level detail
- **Conflicting clauses**: identified with both conflicting sections noted
- **Out-of-format documents**: validation catches unexpected structure
- **High-risk indicators**: risk_score threshold triggers mandatory human review

## Production Considerations

- Audit trail would use append-only database, not static data
- Integration with contract management systems (DocuSign, Ironclad)
- Version tracking for document amendments
- Batch processing for large document volumes
- Human reviewer interface for flagged documents
```

### Critério de pronto

README completo com dados reais.

---

## Dia 8 — 20 de maio — Demo e elevator pitch

### Pitch de 30 segundos

> "I built a document review pipeline in n8n that extracts structured fields from semi-structured business documents using Claude, applies rule-based validation, scores risk, and triggers human review for high-risk cases — combining LLM flexibility with deterministic validation for auditability."

### Exercício

- Screenshots em `docs/screenshots/document-review-pipeline/`
- Pitch praticado até fluente
- Vídeo gravado ou agendado

### Critério de pronto

Screenshots guardados. Pitch fluente. Vídeo gravado ou data definida.

---

## Dia 9 — 21 de maio — Revisão dos 3 projetos e narrativa do portefólio

### Objetivo
Ter uma visão coerente do portefólio antes de passar à fase de candidaturas.

### Exercício — Narrativa do portefólio

Escreve (em texto) as respostas a estas 3 perguntas:

1. "Qual é o fio condutor dos teus 3 projetos?"
2. "O que cada projeto prova sobre as tuas competências?"
3. "Como é que os 3 juntos contam uma história para uma posição de Applied AI Engineer?"

### Pitch do portefólio completo (2 minutos)

> "I built three applied AI automation workflows in n8n, all using Claude for structured decision-making: a lead intake router for inbound qualification, an email triage agent for operations teams, and a document review pipeline for compliance-oriented document processing. All three focus on production-oriented patterns: output validation, fallback handling, idempotency, and human review queues."

Pratica este pitch. Vai usá-lo em entrevistas.

### Critério de pronto

Narrativa escrita. Pitch do portefólio praticado e fluente.

---

## O que tens no fim da Fase 4

- 3 projetos completamente documentados e demonstráveis
- Narrativa coerente do portefólio
- Pitch de 2 minutos que cobre os 3 projetos
- Pronta para iniciar candidaturas activas
