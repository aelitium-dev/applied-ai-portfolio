# Formação Completa — Document Review Pipeline

## 1. Objetivo desta formação

Este documento explica o `Document Review Pipeline` como sistema aplicado, não como brinquedo técnico.

O objetivo é ajudar-te a perceber:

- porque análise documental com LLM é um problema relevante
- como o workflow foi desenhado
- onde termina a extração e começa a validação
- porque a combinação de modelo + regras é tão importante
- como posicionar este projeto como algo mais sério e enterprise

Este projeto aproxima-se mais de temas como compliance, governação, auditoria e revisão operacional do que os outros dois.

---

## 2. O que este projeto é

O `Document Review Pipeline` é um workflow que recebe texto extraído de um documento, pede a um modelo Claude que identifique a estrutura principal do documento, extrai campos-chave e organiza um output com sinais de risco e necessidade de revisão humana.

Em termos simples, ele tenta transformar um documento semi-estruturado em algo utilizável por um sistema.

O valor não está em “resumir um PDF”. O valor está em:

- estruturar informação
- detetar falhas ou incertezas
- marcar risco
- separar o que pode ser automatizado do que exige revisão humana

---

## 3. Problema de negócio que este projeto resolve

Equipas que lidam com contratos, anexos, políticas, statements of work ou documentos administrativos enfrentam problemas recorrentes:

- os documentos não vêm num formato consistente
- a informação relevante está espalhada
- alguns campos faltam
- os riscos nem sempre são explícitos
- há conflitos subtis entre secções

Sem um sistema, isto gera:

- revisão manual lenta
- inconsistência entre revisores
- mais risco de deixar passar problemas
- pouca rastreabilidade do que foi detetado e porquê

Este projeto tenta organizar essa primeira camada de análise.

---

## 4. Estado atual do workflow

Tal como o `Email Triage Agent`, este projeto já tem um núcleo real de classificação/extração, mas ainda está em modo controlado.

Já tem:

- chamada real à Anthropic Claude API
- output estruturado
- validação pós-modelo
- marcação de `needs_human_review`
- risk level
- logging final

Ainda não tem:

- ingestão real de ficheiros PDF
- OCR integrado
- persistência externa enterprise
- comparação entre versões do mesmo documento
- highlighting das cláusulas diretamente no documento original

Ou seja: o coração analítico já existe, mas o ecossistema à volta ainda pode crescer.

---

## 5. Estrutura técnica atual

O ficheiro principal do workflow é:

- `workflow/document-review-pipeline.n8n.json`

A sequência atual é:

1. `Manual Trigger`
2. `Sample Input`
3. `Claude API Call`
4. `Validate Output`
5. `Build Log Entry`

Isto permite testar o motor de análise documental sem depender já de upload real, OCR ou armazenamento externo.

---

## 6. O papel de cada node

### 6.1 `Manual Trigger`

Dispara o workflow manualmente no n8n.

### 6.2 `Sample Input`

Fornece um documento de exemplo em texto puro.

Isto é útil porque te permite testar a lógica documental sem introduzir logo complexidade de ficheiros ou OCR.

### 6.3 `Claude API Call`

Pede ao modelo que devolva um JSON com campos como:

- `document_type`
- `parties`
- `effective_date`
- `amount`
- `issues`
- `risk_level`
- `needs_human_review`
- `confidence_note`

### 6.4 `Validate Output`

Verifica se a resposta tem a forma correta e se os campos mínimos fazem sentido.

### 6.5 `Build Log Entry`

Enriquece o output com informação de execução e prepara uma saída que seja legível e rastreável.

---

## 7. Porque este projeto é mais “enterprise”

Este projeto parece mais premium porque se aproxima de situações onde erro e rastreabilidade têm mais peso.

Em comparação com triagem de leads ou emails, análise documental toca em temas como:

- contratos
- obrigações
- termos inconsistentes
- datas
- montantes
- cláusulas em falta
- documentos de natureza regulatória

Isto faz com que o projeto seja especialmente bom para te posicionar em contextos onde auditabilidade e confiança importam mais.

---

## 8. O que significa “semi-structured document”

Um documento semi-estruturado é um documento que tem alguma forma reconhecível, mas não está organizado como uma base de dados limpa.

Exemplo:

- um contrato tem secções, partes, datas e montantes
- mas essa informação não está em colunas perfeitas
- e pode aparecer em posições diferentes consoante o documento

É por isso que LLMs podem ser úteis: ajudam a identificar estrutura onde não existe uma grelha rígida.

---

## 9. O que significa “extração” neste contexto

Extração significa pegar em informação espalhada no texto e transformá-la em campos concretos.

Exemplo:

de:

> "Service Agreement between NorthGrid and Aster Consulting. Effective date: 2026-05-01. Total amount: 12000 EUR."

para:

```json
{
  "document_type": "service_agreement",
  "parties": ["NorthGrid", "Aster Consulting"],
  "effective_date": "2026-05-01",
  "amount": "12000 EUR"
}
```

---

## 10. Porque extração sozinha não basta

Um erro comum é achar que basta “extrair campos”.

Não basta.

Porque um sistema documental útil precisa de perguntar também:

- os campos extraídos fazem sentido?
- há contradições?
- faltam partes importantes?
- o risco é baixo, médio ou alto?
- isto deve avançar automaticamente ou precisa de humano?

É por isso que o projeto junta extração e validação.

---

## 11. O que significa `issues`

O campo `issues` serve para listar problemas, conflitos ou incertezas detetados na análise.

Exemplos:

- conflito nos termos de pagamento
- partes em falta
- data efetiva ausente
- linguagem demasiado ambígua

Este campo é importante porque transforma o output em algo acionável, não apenas descritivo.

---

## 12. O que significa `risk_level`

O `risk_level` traduz o grau de cautela que o sistema associa ao documento.

Os níveis usados são:

- `low`
- `medium`
- `high`

Este campo não é um julgamento jurídico absoluto. É um sinal operacional.

Ou seja:

- pode seguir com pouca fricção?
- precisa de revisão?
- merece atenção extra?

---

## 13. O que significa `needs_human_review`

Este campo existe porque há documentos que não devem seguir sozinhos para uma decisão automática.

Casos típicos:

- conflito interno no documento
- tipo documental pouco claro
- campos essenciais em falta
- risco médio ou alto
- linguagem juridicamente ambígua

Este campo mostra que o workflow não tenta substituir revisão humana onde isso seria irresponsável.

---

## 14. Porque a combinação LLM + regras é forte

Uma das ideias mais importantes deste projeto é esta:

- o modelo é bom a reconhecer estrutura e inferir contexto
- as regras são boas a impor consistência

Separadamente, nenhum dos dois é suficiente.

Juntos, criam um sistema mais robusto.

Isto é um padrão muito relevante em Applied AI.

---

## 15. O que o `Validate Output` faz aqui

O `Validate Output` garante que a resposta do modelo não entra diretamente no sistema sem controlo.

Ele confirma, por exemplo:

- se o tipo documental é válido
- se o risco pertence aos níveis permitidos
- se `parties` é array
- se `issues` é array
- se há campos críticos em falta

Se algo vier mal, o sistema aplica fallback e pode elevar o caso para revisão.

---

## 16. O que este projeto já prova

Este projeto já prova que sabes:

- pensar em documentos como sistema e não como texto solto
- pedir extração estruturada a um modelo
- combinar output probabilístico com validação determinística
- trabalhar com risco e revisão humana
- pensar em auditabilidade e controlo

Isto é particularmente forte para vagas mais aplicadas e enterprise.

---

## 17. O que ainda falta para ele ficar ainda mais forte

### 17.1 OCR real

Ainda não há extração real de texto a partir de PDF ou imagem.

### 17.2 Highlighting documental

O sistema ainda não mostra diretamente em que parte do documento encontrou cada problema.

### 17.3 Version comparison

Ainda não compara duas versões do mesmo documento.

### 17.4 Persistência externa

Ainda não guarda resultados num sistema dedicado de longo prazo.

### 17.5 Human review workflow operacional

Ainda não existe uma fila real de revisão humana ligada a uma ferramenta concreta.

---

## 18. Como falar deste projeto em entrevista

Uma formulação forte seria:

> "I built a document review workflow in n8n that uses Claude to extract structured fields from semi-structured business documents, validate the result, surface issues, assign a risk level, and flag cases for human review. The value of the project is not only extraction, but combining model output with operational checks and explicit review boundaries."

---

## 19. Como explicar a uma pessoa não técnica

Podes dizer:

> "Este sistema lê um documento em texto, identifica os elementos principais, procura sinais de risco e organiza o resultado de forma estruturada. Quando falta contexto ou há risco, marca o documento para revisão humana."

---

## 20. Casos que queres conseguir mostrar

Em demonstração, queres conseguir mostrar situações como:

- contrato simples com baixo risco
- documento com conflito de termos de pagamento
- documento com partes em falta
- documento de tipo pouco claro
- addendum de dados com revisão necessária

Quanto mais estes casos parecerem reais, mais forte fica o projeto.

---

## 21. Porque este projeto ajuda o teu posicionamento

Se o `Lead Intake Router` mostra fluxo operacional e o `Email Triage Agent` mostra gestão de texto ambíguo, o `Document Review Pipeline` mostra algo mais sofisticado:

- sensibilidade para controlo
- relação entre extração e risco
- preocupação com auditabilidade
- noção de limites da automação

Isto aproxima-te mais de narrativas enterprise, governance e deployment responsável.

---

## 22. Troubleshooting rápido

### Problema: `document_type` vem errado

Verificar:

- o texto de input é suficiente?
- o prompt distingue bem os tipos documentais?
- o documento é realmente claro?

### Problema: `risk_level` parece exagerado

Verificar:

- as instruções do prompt estão conservadoras demais?
- o output do modelo está a interpretar ausência de campos como risco forte?

### Problema: `issues` vem vazio em documentos problemáticos

Verificar:

- o prompt pede explicitamente deteção de conflitos?
- os exemplos de teste incluem problemas reais?

### Problema: tudo vai para revisão humana

Verificar:

- as regras do validador estão demasiado restritivas?
- o modelo está inseguro porque o documento é curto ou ambíguo?

---

## 23. Conclusão

O `Document Review Pipeline` é um projeto valioso porque mostra uma camada mais séria de Applied AI.

Não é apenas classificação ou resumo. É um sistema que tenta transformar documentos semi-estruturados em outputs analisáveis, com noção de risco, validação e revisão humana.

Isto torna-o especialmente útil para o teu posicionamento em contextos enterprise e deployment-oriented.
