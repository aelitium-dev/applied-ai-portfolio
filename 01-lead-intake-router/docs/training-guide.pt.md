# Formação Completa — Lead Intake Router

## 1. Objetivo desta formação

Este documento existe para explicar, de forma clara e humana, o que foi construído, porque foi construído assim, como funciona na prática, e como falar sobre este projeto com confiança.

A ideia não é só perceber o código ou os nodes do n8n. A ideia é perceber o sistema como um todo:

- o problema que ele resolve
- a lógica operacional por trás
- o que já está sólido
- o que ainda falta para ser ainda mais robusto
- como demonstrar este projeto a alguém de negócio, a um recrutador, ou a uma equipa técnica

Se leres este documento do início ao fim, deves conseguir explicar o workflow sem depender de memória difusa ou de linguagem vaga.

---

## 2. O que este projeto é, em linguagem simples

O `Lead Intake Router` é um workflow que recebe um lead, interpreta o pedido com ajuda de um modelo da Claude, classifica esse lead e decide para onde o encaminhar.

Em vez de deixar um formulário, email ou pedido comercial perdido numa caixa de entrada, o sistema transforma esse pedido num resultado estruturado.

Na prática, o output final responde a perguntas como:

- este lead está a pedir preço?
- este lead parece enterprise?
- este lead devia ir para vendas, partnerships, suporte ou revisão manual?
- este caso precisa de atenção humana?

Isto é importante porque muitas empresas têm um problema muito simples e muito caro: recebem leads, pedidos e sinais de interesse, mas não têm uma forma consistente de os classificar e encaminhar.

---

## 3. Problema de negócio que este workflow resolve

O problema de base é este:

1. entram pedidos por formulário, webhook ou outro canal
2. esses pedidos vêm em texto livre
3. o texto pode ser ambíguo, incompleto, ou misturar intenções
4. alguém tem de decidir rapidamente o que fazer com isso

Sem sistema, acontecem várias coisas más:

- leads bons ficam sem resposta
- pedidos enterprise vão para a equipa errada
- pedidos de suporte são tratados como oportunidades comerciais
- pedidos pouco claros consomem tempo desnecessário
- não existe histórico ou lógica consistente

O workflow foi desenhado para reduzir esse caos.

---

## 4. O que foi construído até agora

### 4.1 Estrutura geral do portefólio

Foi criada uma pasta de portefólio com três projetos:

- `Lead Intake Router`
- `Email Triage Agent`
- `Document Review Pipeline`

O projeto mais avançado é o `Lead Intake Router`, que passou a ser o projeto âncora.

### 4.2 Porque este é o projeto âncora

Este projeto foi escolhido como âncora porque combina várias coisas que o mercado realmente valoriza:

- webhook real
- integração com LLM real
- classificação operacional
- validação do output
- persistência
- lógica de idempotência
- documentação clara

Ou seja: não é só "um prompt". É um pequeno sistema.

---

## 5. Mapa dos ficheiros importantes

### 5.1 Ficheiro principal do workflow

O ficheiro principal para importar no n8n é:

- `workflow/lead-intake-router.n8n.json`

Este é o ficheiro canónico. É a referência principal.

### 5.2 Cópia legada

Existe também:

- `workflow/lead_intake_router_updated.json`

Esta cópia foi mantida sincronizada para evitar confusão com testes antigos. Não deve ser tratada como a origem principal.

### 5.3 Outros ficheiros importantes

- `README.md` → visão geral do projeto
- `docs/architecture.md` → arquitetura técnica resumida
- `docs/limitations.md` → limitações conhecidas
- `data/leads_dataset.json` → dataset de teste
- `data/expected_outputs.json` → outputs esperados
- `workflow/prompt.txt` → prompt-base de referência
- `workflow/workflow-spec.json` → blueprint conceptual do fluxo

---

## 6. Arquitetura mental do sistema

A melhor forma de compreender este workflow é pensar nele como uma cadeia de decisão.

### 6.1 Sequência principal

O fluxo é este:

1. receber input
2. normalizar o input
3. criar uma chave de idempotência
4. verificar se já existe resultado para esse input
5. se não existir, chamar a Claude
6. validar o output
7. persistir o resultado
8. responder ao pedido

### 6.2 Forma curta de memorizar

Podes memorizar assim:

`entrada -> limpeza -> deduplicação -> classificação -> validação -> persistência -> resposta`

---

## 7. O que faz cada node

### 7.1 `Lead Intake Webhook`

Este node é o ponto de entrada do workflow.

É ele que recebe pedidos externos via `POST`.

Na prática, quando fazes um `Invoke-RestMethod` no PowerShell, estás a falar com este node.

O papel dele é apenas aceitar o pedido e iniciar a execução.

### 7.2 `Normalize Input`

Este node pega no payload recebido e organiza-o numa estrutura consistente.

Porque isto importa?

Porque o mundo real não manda dados perfeitos. Um payload pode ter:

- `lead_id`
- `id`
- `message`
- `description`
- `text`
- ou campos em formatos ligeiramente diferentes

O node de normalização garante que, a partir daqui, o resto do sistema trabalha com uma estrutura previsível.

### 7.3 `Build Idempotency Key`

Este node cria uma chave única para representar o pedido.

A função dele é responder à pergunta:

> "Se este mesmo pedido voltar a entrar, como sabemos que já o vimos antes?"

Sem esta chave, o sistema não consegue tratar duplicados de forma inteligente.

### 7.4 `Check Existing Result`

Este node consulta um ficheiro JSON persistente no volume Docker do n8n para ver se já existe um resultado guardado para a mesma `idempotency_key`.

Se já existir, o sistema deve idealmente devolver esse resultado e evitar repetir a classificação.

Este é o coração da deduplicação.

### 7.5 `HTTP Request`

Este node chama a Anthropic Messages API.

É aqui que o sistema envia o pedido HTTP ao modelo para transformar texto livre em output estruturado.

Neste projecto, este node já inclui:

- prompt com schema explícito
- pedido para devolver apenas JSON
- leitura da chave `ANTHROPIC_API_KEY` a partir do ambiente do n8n

### 7.6 `Validate Output`

Este node faz uma coisa essencial:

não confia cegamente na resposta do modelo.

Ele verifica:

- se o JSON é válido
- se os valores pertencem às listas permitidas
- se o `summary` existe
- se o routing faz sentido

Se houver problema, entra fallback.

### 7.7 `Persist Result`

Este node guarda o resultado final no ficheiro persistente do workflow.

Também cria um log resumido da execução.

É este node que transforma uma execução temporária em rasto persistente.

---

## 8. O que significa “normalizar input”

Normalizar input significa pegar num pedido recebido do mundo exterior e convertê-lo numa forma previsível.

Exemplo:

Um payload pode vir assim:

```json
{
  "id": "lead_001",
  "description": "We want pricing and onboarding details"
}
```

Outro pode vir assim:

```json
{
  "lead_id": "lead_001",
  "message": "We want pricing and onboarding details"
}
```

Para o resto do workflow, interessa que ambos passem a significar a mesma coisa.

Isso é normalização.

---

## 9. O que significa “idempotência” neste projeto

Idempotência é a capacidade de receber o mesmo pedido mais do que uma vez sem criar resultados duplicados ou inconsistentes.

Exemplo simples:

- um formulário é enviado duas vezes por engano
- um webhook é repetido por um retry externo
- o utilizador clica duas vezes no botão

Se o sistema não for idempotente, pode:

- criar dois registos iguais
- enviar dois alertas
- classificar duas vezes
- poluir o CRM

Neste projeto, a idempotência começa com a `idempotency_key`.

Ainda há espaço para melhorar o short-circuit completo, mas a base conceptual e estrutural já existe.

---

## 10. O que significa “persistência” aqui

Persistência é guardar o resultado para que ele continue a existir depois da execução acabar.

Sem persistência, o workflow executa e desaparece.

Com persistência, ficas com:

- histórico
- reconsulta
- base para deduplicação
- rastreabilidade

Neste projeto, a persistência está a ser feita num ficheiro JSON dentro do volume Docker do n8n: `/home/node/.n8n/storage/lead-intake-router-results.json`.

Isto não é o estado final ideal de produção, mas é suficientemente real para um projeto âncora de portefólio.

---

## 11. Porque foi usado armazenamento local no volume n8n

Foi usado armazenamento local no volume n8n porque dá três vantagens importantes:

1. funciona dentro do próprio n8n
2. evita dependência imediata de Postgres, Redis ou Data Store
3. torna o workflow mais portátil para demonstração

Em termos simples:

- é melhor do que nada
- é útil para aprender e demonstrar
- mas não substitui uma base de dados real num cenário mais robusto

---

## 12. Como funciona a chamada à Claude

A chamada é feita para:

- `https://api.anthropic.com/v1/messages`

Com headers como:

- `x-api-key`
- `anthropic-version`
- `content-type: application/json`

O corpo da chamada contém:

- `model`
- `max_tokens`
- `temperature`
- `messages`

O modelo recebe um prompt com o payload do lead e instruções para devolver um JSON com campos específicos.

---

## 13. Porque o prompt é tão importante

O prompt não serve só para “pedir uma resposta”.

Neste projeto, o prompt serve para impor disciplina ao modelo.

Ele define:

- quais campos devem existir
- quais valores são permitidos
- como lidar com casos ambíguos
- que formato deve ser devolvido

Sem esse prompt mais rígido, o modelo pode responder:

- com texto livre
- com JSON incompleto
- com explicações desnecessárias
- com campos inesperados

---

## 14. O que é “structured output”

Structured output é quando a resposta do modelo vem numa estrutura previsível, normalmente JSON.

Em vez de responder assim:

> "Parece um pedido enterprise com prioridade alta"

responde assim:

```json
{
  "lead_type": "enterprise_inquiry",
  "priority": "high",
  "route_to": "crm_enterprise",
  "summary": "..."
}
```

Isto permite automação real.

---

## 15. Porque existe o `Validate Output`

Mesmo quando o modelo responde em JSON, o sistema não deve assumir que está tudo bem.

O validador existe para verificar:

- o JSON está mesmo bem formado?
- os campos existem?
- os valores estão dentro do permitido?
- o `summary` foi devolvido?

Quando o modelo falha, o sistema não colapsa imediatamente. Em vez disso, aplica fallback.

Isto é um comportamento muito mais próximo de produção.

---

## 16. O que significa `validation_status`

Este campo diz-te se a saída do modelo passou limpa ou se precisou de correção.

### Valores mais importantes

- `ok` → o output veio como esperado
- `fallback_applied` → houve problema e o sistema teve de corrigir ou completar algo

Este campo é importante porque mostra maturidade operacional.

Não basta ter output; interessa saber se o output foi fiável ou remendado.

---

## 17. O que significa `manual_review_reason`

Este campo explica porque um caso foi desviado para revisão manual ou porque a validação entrou em fallback.

É útil porque transforma um erro opaco em algo legível.

Exemplo:

- `Invalid JSON returned by Claude`
- `Missing summary`
- `Invalid route_to`

Isto ajuda muito em debugging e em auditoria.

---

## 18. O que significa `review_queue`

Quando um caso não deve seguir de forma automática, o sistema marca uma fila de revisão manual.

Isso evita duas armadilhas comuns:

- automatizar demais
- confiar cegamente em resultados ambíguos

Este campo é a ponte entre automação e supervisão humana.

---

## 19. O que foi corrigido ao longo do processo

### 19.1 Problema com Docker

No início, o Docker não estava realmente a correr, apesar do cliente existir.

Foi preciso distinguir:

- Docker instalado
- Docker engine ativo

### 19.2 Problema com `GET` vs `POST`

O webhook foi inicialmente aberto no browser, o que gerou erro de método.

Isto ensinou uma diferença prática entre:

- abrir URL
- enviar request HTTP correto

### 19.3 Problema com modelos Anthropic

Foram testados modelos que devolveram `404 not_found_error`.

Isto mostrou que:

- nem todos os identificadores de modelo estão disponíveis para todas as contas
- o nome do modelo tem de ser válido para a tua chave e conta

### 19.4 Problema com `summary` em falta

A classificação chegou correta, mas sem `summary`.

O validador tratou isso com fallback, o que provou que a validação estava a funcionar.

### 19.5 Problema com duplicação no canvas

Havia duas versões do workflow no mesmo canvas: a linha original e a linha importada.

Isto criou ruído visual e risco de confusão.

Foi preciso perceber qual era a versão realmente testada e tratá-la como referência.

### 19.6 Problema de ficheiros desalinhados

Existiam dois ficheiros do workflow em disco.

Foi necessário sincronizá-los e definir um ficheiro canónico de importação.

---

## 20. Resultados reais já obtidos

Foram observados pelo menos estes cenários reais:

### 20.1 Caso pricing

Resultado observado:

- `lead_type: pricing_request`
- `priority: medium`
- `route_to: crm_sales`

### 20.2 Caso enterprise

Resultado observado:

- `lead_type: enterprise_inquiry`
- `priority: high`
- `route_to: crm_enterprise`
- `validation_status: ok`

Isto é muito importante porque já não estamos a falar de uma hipótese teórica. Há respostas reais do endpoint.

---

## 21. O que este projeto já prova sobre ti

Este projeto já prova que:

- sabes pôr um webhook a receber dados reais
- sabes integrar uma API LLM em n8n
- sabes pedir output estruturado
- sabes validar a resposta do modelo
- sabes pensar em fallback e revisão humana
- sabes guardar resultados e manter rasto técnico

Isto é exatamente o tipo de coisa que diferencia um projeto de demo de um projeto com mentalidade de deployment.

---

## 22. O que ainda não está perfeito

É importante seres honesta sobre os limites.

### 22.1 Idempotência ainda pode melhorar

A base existe, mas o short-circuit ainda merece ser verificado e endurecido melhor.

### 22.2 Persistência ainda não é externa

Ainda não tens Postgres, Redis ou Data Store dedicado.

### 22.3 Não há integração final com CRM real

O workflow já decide `route_to`, mas ainda não empurra para um CRM real.

### 22.4 Não há avaliação sistemática em lote

Ainda não há benchmark com muitos casos, métricas e relatório agregado.

Nada disto invalida o projeto. Só define o próximo nível.

---

## 23. Como demonstrar este projeto a alguém

### 23.1 A uma pessoa de negócio

Explica assim:

> "Este workflow recebe um lead em texto livre, interpreta a intenção, decide prioridade e destino, valida a resposta e guarda o resultado para evitar desorganização operacional."

### 23.2 A um recrutador

Explica assim:

> "Built a real n8n lead intake workflow with webhook ingestion, Claude-based structured classification, schema validation, retry logic, and persistent result handling."

### 23.3 A uma equipa técnica

Explica assim:

> "The workflow normalizes inbound data, generates an idempotency key, checks cached results, calls the Anthropic Messages API, validates structured JSON, and persists the routed result with execution metadata."

---

## 24. Como falar do projeto em entrevista

Uma resposta boa seria:

> "I built a lead intake routing workflow in n8n to simulate a realistic enterprise automation scenario. The workflow receives inbound lead payloads through a webhook, normalizes the input, generates an idempotency key, checks for existing results, calls Claude for structured classification, validates the JSON output, and persists the result with execution metadata. I added retries, fallback handling for invalid model output, and review queue tagging for uncertain cases. The focus was not just model usage, but operational reliability."

---

## 25. O que fazer a seguir, sem te dispersares

A ordem certa é:

1. exportar a versão final que está a correr no n8n
2. substituir o ficheiro canónico se necessário
3. guardar screenshots reais
4. atualizar o README com outputs reais
5. testar duplicados para validar melhor a idempotência
6. só depois passar ao `Email Triage Agent`

---

## 26. Checklist de domínio

Se consegues responder a estas perguntas, já dominas muito mais do que achas.

### 26.1 Perguntas de sistema

- Qual é o input?
- Qual é o output?
- Onde é tomada a decisão?
- Onde é tratada a ambiguidade?
- Onde é feita a persistência?
- Onde está a lógica de retries?
- Onde está o fallback?

### 26.2 Perguntas de fiabilidade

- O que acontece se o modelo devolver JSON inválido?
- O que acontece se o mesmo lead entrar duas vezes?
- O que acontece se a API falhar temporariamente?
- O que acontece se faltar um campo?

### 26.3 Perguntas de comunicação

- Como explicas o projeto em 30 segundos?
- Como explicas a alguém não técnico?
- Como explicas a diferença entre demo e deployment?

---

## 27. Troubleshooting rápido

### Problema: webhook dá 404 ou erro de método

Verificar:

- estás a usar `POST`?
- estás a usar `webhook-test` em modo teste?
- estás a usar `webhook` em modo production?

### Problema: Claude devolve erro 404 de modelo

Verificar:

- o nome do modelo existe para a tua conta?
- estás a usar um modelo suportado?
- o `ANTHROPIC_MODEL` está definido de forma correta?

### Problema: `validation_status` dá `fallback_applied`

Verificar:

- o modelo devolveu todos os campos?
- o `summary` veio preenchido?
- o JSON veio limpo?

### Problema: output final parece curto demais

Verificar:

- a versão do workflow ativa no canvas é a certa?
- o node final está a devolver o objeto completo?
- não tens uma versão antiga ainda publicada?

---

## 28. Conclusão

O ponto mais importante desta formação é este:

já não estás a trabalhar só em ideias.

Já tens um sistema que:

- recebe input real
- fala com um modelo real
- toma uma decisão estruturada
- valida essa decisão
- guarda o resultado

Isso muda completamente o teu posicionamento.

Antes, podias dizer:

> "estou a aprender automação com IA"

Agora podes dizer:

> "I built and tested a real lead intake routing workflow with webhook ingestion, model-based classification, output validation, and persistent handling in n8n."

Essa diferença é enorme.

---

## 29. Percurso guiado de aprendizagem no n8n

Se quiseres estudar este projeto sem te perderes no canvas, usa esta ordem:

### 29.1 Primeiro: confirmar o estado certo

- o workflow certo deve ser importado a partir de `workflow/lead-intake-router.n8n.json`
- a instância do `n8n` pode estar vazia mesmo que o ficheiro exista no disco
- o facto de um workflow não aparecer no UI não significa que desapareceu do projeto

### 29.2 Depois: ler node a node

Lê primeiro a sequência antes de abrir detalhes:

```text
Lead Intake Webhook
→ Normalize Input
→ Build Idempotency Key
→ Check Existing Result
→ HTTP Request
→ Validate Output
→ Persist Result
```

Perguntas mínimas para orientar a leitura:

- onde entra o pedido?
- onde se cria a chave de duplicados?
- onde é feita a chamada ao modelo?
- onde se valida a resposta?
- onde se guarda o resultado?

### 29.3 Só depois: executar

A ordem certa é sempre:

1. importar
2. confirmar estrutura
3. confirmar configuração
4. ativar o workflow
5. testar o webhook
6. só depois corrigir ou melhorar

Em termos simples:

```text
input → decisão → validação → memória
```

---

## 30. Teste controlado passo a passo

### 30.1 No n8n

- abrir o workflow importado
- confirmar que o node de entrada é `Lead Intake Webhook`
- confirmar que o endpoint é `/webhook/lead-intake-router`
- clicar em `Activate`

### 30.2 No PowerShell

Preparar o payload:

```powershell
$body = @{
  lead_id     = "lead_test_001"
  source      = "website_form"
  name        = "Claire Martin"
  company     = "Nordic Retail Ops"
  role        = "Operations Manager"
  country     = "France"
  team_size   = 18
  email       = "claire@example.com"
  message     = "We want pricing and onboarding details."
  received_at = "2026-04-14T10:17:52.980Z"
} | ConvertTo-Json
```

Executar o pedido:

```powershell
Invoke-RestMethod -Method Post `
  -Uri "http://localhost:5678/webhook/lead-intake-router" `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

### 30.3 O que deves receber

Se tudo estiver bem configurado, o output final deve incluir campos como:

- `lead_type`
- `priority`
- `route_to`
- `summary`
- `needs_human_review`

### 30.4 Se falhar

Lê o erro antes de mexer no workflow.

Diagnósticos mais comuns:

- `Impossible de se connecter au serveur distant` → `n8n` não está a correr ou workflow não está ativo
- erro de modelo → `ANTHROPIC_API_KEY` ou `ANTHROPIC_MODEL` mal configurados
- `fallback_applied` → o modelo respondeu com JSON inválido ou incompleto

---

## 31. Check final de aprendizagem

Considera esta parte concluída se consegues responder sem hesitar:

- O que faz o `Lead Intake Webhook`?
- Porque existe `Normalize Input`?
- Para que serve a `idempotency_key`?
- O que verifica `Check Existing Result`?
- Porque é que o único ponto de IA está no `HTTP Request`?
- O que protege `Validate Output`?
- Porque é que `Persist Result` é necessário?

Resposta curta esperada:

```text
Este workflow recebe um lead, normaliza os dados, detecta duplicados,
chama o modelo, valida a resposta e guarda o resultado.
```

Se já consegues dizer isto com confiança, então já não estás só a “mexer em nodes”.
Já estás a compreender o sistema.
