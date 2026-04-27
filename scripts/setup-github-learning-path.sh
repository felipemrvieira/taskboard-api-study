#!/usr/bin/env bash

set -euo pipefail

PROJECT_TITLE="Taskboard API Learning Path"
ENABLE_PROJECT="${ENABLE_PROJECT:-true}"

log() {
  printf '[setup] %s\n' "$*"
}

warn() {
  printf '[setup][warn] %s\n' "$*" >&2
}

die() {
  printf '[setup][error] %s\n' "$*" >&2
  exit 1
}

require_command() {
  command -v "$1" >/dev/null 2>&1 || die "Comando obrigatório não encontrado: $1"
}

ensure_gh_auth() {
  gh auth status >/dev/null 2>&1 || die "O GitHub CLI não está autenticado. Rode: gh auth login"
}

detect_repo() {
  if [[ -n "${1:-}" ]]; then
    printf '%s\n' "$1"
    return
  fi

  gh repo view --json nameWithOwner --jq '.nameWithOwner' 2>/dev/null || true
}

render_bullets() {
  local raw="$1"
  local item
  IFS=';' read -r -a items <<< "$raw"
  for item in "${items[@]}"; do
    if [[ -n "${item// }" ]]; then
      printf -- '- %s\n' "$item"
    fi
  done
}

render_questions() {
  local raw="$1"
  local index=1
  local item
  IFS=';' read -r -a items <<< "$raw"
  for item in "${items[@]}"; do
    if [[ -n "${item// }" ]]; then
      printf '%d. %s\n' "$index" "$item"
      index=$((index + 1))
    fi
  done
}

build_issue_body() {
  local objective="$1"
  local topics="$2"
  local delivery="$3"
  local criteria="$4"
  local questions="$5"

  cat <<EOF
## Objetivo

$objective

## Tópicos para estudar

$(render_bullets "$topics")
## Entrega esperada

$(render_bullets "$delivery")
## Critérios de aceite

$(render_bullets "$criteria")
## Perguntas para responder

$(render_questions "$questions")
EOF
}

ensure_label() {
  local name="$1"
  local color="$2"
  local description="$3"

  gh label create "$name" \
    --repo "$REPO" \
    --color "$color" \
    --description "$description" \
    --force >/dev/null

  log "Label pronta: $name"
}

find_milestone_number() {
  local title="$1"
  gh api --paginate "repos/$REPO/milestones?state=all&per_page=100" \
    --jq ".[] | select(.title == \"$title\") | .number" 2>/dev/null | head -n 1 || true
}

ensure_milestone() {
  local module="$1"
  local description="$2"
  local title="${MILESTONES[$module]}"

  if [[ -n "$(find_milestone_number "$title")" ]]; then
    log "Milestone já existe: $title"
    return
  fi

  gh api "repos/$REPO/milestones" \
    --method POST \
    -f title="$title" \
    -f description="$description" >/dev/null

  log "Milestone criada: $title"
}

find_issue_number_by_title() {
  local title="$1"
  gh issue list \
    --repo "$REPO" \
    --state all \
    --limit 200 \
    --search "\"$title\" in:title" \
    --json number,title \
    --jq ".[] | select(.title == \"$title\") | .number" 2>/dev/null | head -n 1 || true
}

ensure_project() {
  PROJECT_READY="false"
  PROJECT_NUMBER=""

  if [[ "$ENABLE_PROJECT" != "true" ]]; then
    warn "Criação de GitHub Project desabilitada via ENABLE_PROJECT=false."
    return
  fi

  if ! gh project list --owner "$OWNER" --limit 100 --format json >/dev/null 2>&1; then
    warn "Não foi possível acessar GitHub Projects. Verifique o escopo 'project' com: gh auth refresh -s project"
    return
  fi

  PROJECT_NUMBER="$(
    gh project list \
      --owner "$OWNER" \
      --limit 100 \
      --format json \
      --jq "if type == \"array\" then .[] else .projects[] end | select(.title == \"$PROJECT_TITLE\") | .number" \
      2>/dev/null | head -n 1 || true
  )"

  if [[ -z "$PROJECT_NUMBER" ]]; then
    PROJECT_NUMBER="$(
      gh project create \
        --owner "$OWNER" \
        --title "$PROJECT_TITLE" \
        --format json \
        --jq '.number' 2>/dev/null || true
    )"

    if [[ -z "$PROJECT_NUMBER" ]]; then
      warn "Falha ao criar o Project. O restante do setup continuará sem board."
      return
    fi

    log "Project criado: $PROJECT_TITLE (#$PROJECT_NUMBER)"
  else
    log "Project já existe: $PROJECT_TITLE (#$PROJECT_NUMBER)"
  fi

  if ! gh project link "$PROJECT_NUMBER" --owner "$OWNER" --repo "$REPO" >/dev/null 2>&1; then
    warn "Não foi possível vincular o repositório ao Project automaticamente."
  fi

  PROJECT_READY="true"
}

create_issue() {
  local module="$1"
  local short_title="$2"
  local labels_csv="$3"
  local objective="$4"
  local topics="$5"
  local delivery="$6"
  local criteria="$7"
  local questions="$8"
  local title="[Módulo $module] $short_title"
  local issue_number
  local body

  issue_number="$(find_issue_number_by_title "$title")"
  if [[ -n "$issue_number" ]]; then
    log "Issue já existe: #$issue_number $title"
    return
  fi

  body="$(build_issue_body "$objective" "$topics" "$delivery" "$criteria" "$questions")"

  local cmd=(gh issue create --repo "$REPO" --title "$title" --body "$body" --milestone "${MILESTONES[$module]}")
  local label
  IFS=',' read -r -a labels <<< "$labels_csv"
  for label in "${labels[@]}"; do
    if [[ -n "${label// }" ]]; then
      cmd+=(--label "$label")
    fi
  done

  if [[ "$PROJECT_READY" == "true" ]]; then
    cmd+=(--project "$PROJECT_TITLE")
  fi

  "${cmd[@]}" >/dev/null
  log "Issue criada: $title"
}

declare -A MILESTONES=(
  ["0"]="Módulo 0 — Setup, terminal, Node.js, npm e Git"
  ["1"]="Módulo 1 — JavaScript essencial para backend"
  ["2"]="Módulo 2 — HTTP e APIs REST"
  ["3"]="Módulo 3 — Primeira API com Express"
  ["4"]="Módulo 4 — Organização em camadas"
  ["5"]="Módulo 5 — Validação e tratamento de erros"
  ["6"]="Módulo 6 — Banco de dados e persistência"
  ["7"]="Módulo 7 — Filtros, busca, paginação e ordenação"
  ["8"]="Módulo 8 — Usuários e relacionamentos"
  ["9"]="Módulo 9 — Autenticação"
  ["10"]="Módulo 10 — Autorização e permissões"
  ["11"]="Módulo 11 — Testes automatizados"
  ["12"]="Módulo 12 — Docker e ambiente local"
  ["13"]="Módulo 13 — Documentação da API"
  ["14"]="Módulo 14 — TypeScript"
  ["15"]="Módulo 15 — Organização modular"
  ["16"]="Módulo 16 — Boas práticas de desenvolvimento"
)

main() {
  require_command gh
  ensure_gh_auth

  REPO="$(detect_repo "${1:-}")"
  [[ -n "$REPO" ]] || die "Não foi possível detectar o repositório. Passe manualmente: ./scripts/setup-github-learning-path.sh owner/repo"
  OWNER="${REPO%%/*}"

  log "Repositório alvo: $REPO"

  ensure_label "study" "1D76DB" "Tarefa de estudo da trilha"
  ensure_label "setup" "0052CC" "Setup inicial e ambiente"
  ensure_label "javascript" "F7DF1E" "Fundamentos de JavaScript"
  ensure_label "http" "0E8A16" "HTTP, REST e contrato da API"
  ensure_label "express" "5319E7" "Endpoints e servidor Express"
  ensure_label "architecture" "8B5CF6" "Organização e arquitetura do código"
  ensure_label "database" "FBCA04" "Banco de dados, Prisma e persistência"
  ensure_label "auth" "D93F0B" "Autenticação e autorização"
  ensure_label "tests" "B60205" "Testes automatizados"
  ensure_label "docker" "0EA5E9" "Docker e ambiente local"
  ensure_label "docs" "0366D6" "Documentação"
  ensure_label "typescript" "3178C6" "Migração e uso de TypeScript"
  ensure_label "mentor-review" "8250DF" "Pronto para revisão do mentor"
  ensure_label "needs-changes" "D73A4A" "Precisa de ajustes"
  ensure_label "good-first-task" "7057FF" "Boa primeira tarefa"
  ensure_label "blocked" "B60205" "Bloqueado por dependência ou dúvida"
  ensure_label "question" "C2E0C6" "Dúvida para alinhar"
  ensure_label "refactor" "A2EEEF" "Refatoração sem mudança funcional"

  ensure_milestone "0" "Base operacional do projeto, terminal, Node.js, npm, Git e estrutura inicial."
  ensure_milestone "1" "Fundamentos de JavaScript aplicados ao backend com dados em memória."
  ensure_milestone "2" "Entendimento de HTTP, REST, verbos e contrato da API antes da implementação."
  ensure_milestone "3" "Primeira API com Express e CRUD de tarefas em memória."
  ensure_milestone "4" "Refatoração para camadas simples com separação de responsabilidades."
  ensure_milestone "5" "Validação de payload e tratamento centralizado de erros."
  ensure_milestone "6" "Persistência real com Prisma e banco relacional."
  ensure_milestone "7" "Filtros, busca, paginação e ordenação na listagem de tarefas."
  ensure_milestone "8" "Usuários, relacionamentos e modelagem 1:N."
  ensure_milestone "9" "Autenticação com hash de senha e JWT."
  ensure_milestone "10" "Autorização com ownership e roles."
  ensure_milestone "11" "Testes automatizados da API."
  ensure_milestone "12" "Ambiente local com Docker e PostgreSQL."
  ensure_milestone "13" "Documentação forte da API."
  ensure_milestone "14" "Migração progressiva para TypeScript."
  ensure_milestone "15" "Reorganização por módulos de domínio."
  ensure_milestone "16" "Consolidação de boas práticas de desenvolvimento."

  ensure_project

  while IFS='|' read -r module title labels objective topics delivery criteria questions; do
    [[ -z "${module:-}" ]] && continue
    create_issue "$module" "$title" "$labels" "$objective" "$topics" "$delivery" "$criteria" "$questions"
  done <<'EOF'
0|Criar estrutura inicial do projeto Node.js|study,setup,good-first-task|Montar a estrutura mínima do projeto para garantir um ponto de partida limpo e executável. A intenção é que você entenda o papel de cada arquivo inicial e consiga explicar por que ele existe.|Node.js;npm;package.json;src/index.js;.gitignore|criar package.json com scripts start e dev;criar src/index.js com execução simples;garantir estrutura inicial do repositório|projeto executa com npm run dev;arquivos iniciais estão organizados;você consegue explicar a função de package.json e src/index.js|O que o package.json controla em um projeto Node.js?;Por que começar simples é melhor do que instalar várias bibliotecas no primeiro momento?
0|Configurar README inicial e fluxo de estudo|study,setup,docs,good-first-task|Escrever um README que oriente a trilha, deixe claro o objetivo do projeto e explique como o estudo será conduzido por issues e PRs.|README;documentação de projeto;fluxo de estudo;issues e PRs|descrever objetivo da trilha;explicar como rodar o projeto;explicar fluxo de issue -> branch -> PR|README apresenta o projeto com clareza;há instruções de execução;há explicação do fluxo de estudo e revisão|O que um README precisa responder para quem está chegando agora?;Como um bom README reduz dependência de comunicação síncrona?
0|Praticar comandos básicos de Git|study,setup,good-first-task|Fixar os comandos mínimos de Git usados no dia a dia do projeto para que o versionamento não vire um gargalo operacional.|git init;git status;git add;git commit;git log;git diff;git branch|registrar um pequeno passo a passo de comandos usados;praticar criação de commit e leitura de diff|você consegue explicar o que mudou antes de commitar;há registro claro de como inspecionar estado e histórico;você não depende de interface gráfica para operações básicas|O que o git status mostra?;Quando usar git diff antes do commit?;Qual a utilidade de branch mesmo em tarefas pequenas?
1|Implementar funções de tarefas em memória|study,javascript,good-first-task|Criar a primeira regra de negócio do projeto usando apenas JavaScript e memória para praticar manipulação de dados sem distração de framework.|funções;arrays;objetos;map;filter;find|implementar listTasks findTaskById createTask updateTask deleteTask markTaskAsDone;usar estrutura consistente de tarefa|funções funcionam sem Express;dados ficam em memória;o código está legível e previsível|Qual função é responsável por localizar uma tarefa específica?;O que muda entre atualizar e marcar como concluída?;Por que começar em memória ajuda no aprendizado?
1|Praticar arrays, objetos e métodos map/filter/find|study,javascript,good-first-task|Treinar leitura e transformação de dados com estruturas centrais do JavaScript usadas o tempo todo em backend.|arrays;objetos;map;filter;find;some;every;reduce|criar exemplos pequenos usando uma lista de tarefas;explicar quando cada método faz sentido|você consegue justificar a escolha de cada método;há exemplos funcionando;os conceitos foram registrados de forma clara|Quando map faz sentido?;Quando filter é mais adequado?;O que find retorna se não houver resultado?
1|Separar funções em módulos|study,javascript,architecture|Sair de um único arquivo e introduzir organização mínima com módulos, sem ainda criar arquitetura exagerada.|módulos CommonJS ou ESM;export/import;organização básica de arquivos|separar funções de tasks em arquivo próprio;manter ponto de entrada simples|responsabilidades estão mais claras;a aplicação continua executando;os imports/exports fazem sentido|Por que separar código em módulos melhora manutenção?;Qual o risco de fragmentar demais cedo demais?
2|Documentar contrato inicial da API REST|study,http,docs|Descrever o contrato da API antes da implementação para consolidar o entendimento de recursos, verbos e respostas esperadas.|HTTP;REST;endpoints;JSON;status codes|documentar GET /tasks GET /tasks/:id POST /tasks PATCH /tasks/:id DELETE /tasks/:id;incluir payloads e respostas básicas|endpoints têm propósito claro;verbos estão coerentes;documentação está entendível por outra pessoa|Por que documentar antes de implementar ajuda?;O que faz um endpoint representar bem um recurso?
2|Estudar e explicar verbos HTTP e status codes|study,http,docs|Transformar conceitos de protocolo em explicações objetivas aplicadas ao projeto da API de tarefas.|GET;POST;PUT;PATCH;DELETE;200;201;204;400;404;500|escrever resumo curto relacionando verbo e status code com cenários reais da API|há ligação clara entre ação e verbo;status codes fazem sentido para os cenários descritos;explicação está prática e não decorada|Qual a diferença entre POST e PATCH?;Quando um 204 faz sentido?;Como escolher entre 400, 404 e 500?
2|Diferenciar params, query params e body|study,http,docs|Eliminar confusão comum em APIs identificando onde cada tipo de dado deve trafegar na requisição.|path params;query params;request body;request design|criar exemplos com /tasks/:id filtros de listagem e criação de tarefa;explicar o papel de cada parte da request|exemplos estão corretos;há explicação do motivo de cada escolha;você consegue apontar quando um dado está no lugar errado|Quando o id vai em params?;Quando filtros vão em query params?;O que pertence ao body em uma criação de recurso?
3|Criar servidor Express básico|study,express,good-first-task|Subir a primeira API do projeto com Express, validando o ciclo básico de requisição e resposta.|Express;app.get;req;res|instalar Express;criar aplicação mínima;subir servidor respondendo uma rota simples|servidor sobe sem erro;há pelo menos uma rota funcional;a estrutura continua simples|O que o Express resolve em relação ao Node puro?;Qual é o menor servidor útil que já valida o setup?
3|Configurar nodemon e scripts de desenvolvimento|study,express|Melhorar o fluxo local de desenvolvimento para evitar reinicialização manual da aplicação a cada mudança.|nodemon;npm scripts;ambiente de desenvolvimento|adicionar nodemon como ferramenta de desenvolvimento;ajustar scripts de execução local|alterações reiniciam a aplicação automaticamente;os scripts fazem sentido;o setup foi documentado|Por que nodemon é devDependency?;O que muda entre script start e script dev?
3|Criar rota GET /health|study,express,good-first-task|Adicionar uma rota simples de saúde para validar se a API está no ar antes de implementar regra de negócio.|app.get;status 200;res.json|criar endpoint GET /health retornando JSON simples|rota responde 200;resposta é JSON;rota pode ser usada para validar o servidor|Por que uma rota de health ajuda no dia a dia?;Qual a diferença entre API disponível e regra de negócio correta?
3|Implementar GET /tasks|study,express|Expor a listagem de tarefas em memória pelo contrato HTTP já definido.|GET;res.json;lista em memória|criar rota para retornar todas as tarefas|rota responde com lista;status code faz sentido;não há lógica excessiva na rota|O que essa rota deveria retornar quando não houver tarefas?;Por que GET não deve alterar estado?
3|Implementar GET /tasks/:id|study,express|Expor a busca de uma tarefa específica por identificador.|req.params;status 200;status 404|criar rota que busca tarefa por id e responde erro se não existir|rota usa params corretamente;retorna tarefa encontrada;retorna 404 quando necessário|Por que o id fica na URL?;O que diferencia 404 de lista vazia?
3|Implementar POST /tasks|study,express|Permitir criação de novas tarefas pela API, ainda com armazenamento em memória.|POST;req.body;status 201|criar rota que recebe payload de tarefa e adiciona item em memória|rota lê body corretamente;retorna 201;resposta contém a tarefa criada|Por que 201 é adequado aqui?;Quais campos mínimos uma tarefa precisa neste estágio?
3|Implementar PATCH /tasks/:id|study,express|Permitir atualização parcial de uma tarefa existente sem reescrever o recurso inteiro.|PATCH;req.params;req.body|criar rota de atualização parcial da tarefa|somente campos enviados são alterados;rota responde corretamente;404 é tratado quando id não existe|Qual a diferença prática entre PATCH e PUT?;O que significa atualização parcial?
3|Implementar DELETE /tasks/:id|study,express|Permitir remoção de tarefas por id seguindo o contrato REST definido para o recurso.|DELETE;status 204;remoção em memória|criar rota para remover tarefa pelo id|item é removido quando existe;status code faz sentido;caso inexistente é tratado|Quando 204 é melhor do que 200?;A resposta de delete precisa devolver body sempre?
3|Atualizar README com endpoints|study,express,docs|Manter a documentação alinhada com a implementação real do módulo Express.|README;documentação de endpoints;exemplos de request/response|adicionar lista de endpoints implementados e exemplos básicos|README reflete a API atual;exemplos funcionam;não há diferença entre contrato e implementação|Qual o risco de documentação desatualizada?;Por que README precisa evoluir junto com a API?
4|Refatorar rotas para Express Router|study,express,architecture,refactor|Extrair rotas do arquivo principal para reduzir acoplamento e preparar a próxima camada.|Express Router;separação de arquivos;organização de rotas|mover rotas para arquivos dedicados usando Router|servidor continua funcionando;arquivo principal ficou mais limpo;rotas estão agrupadas de forma coerente|Quando Router melhora a organização?;Como evitar criar estrutura complexa demais cedo?
4|Criar camada de controllers|study,architecture,refactor|Separar a responsabilidade de entrada e saída HTTP da declaração de rotas.|controller;req;res;separação de responsabilidades|criar controllers para operações de tasks|rotas delegam para controllers;controllers estão focados em HTTP;não há lógica espalhada sem necessidade|O que controller deve fazer?;O que controller não deve concentrar?
4|Criar camada de services|study,architecture,refactor|Mover regras de negócio para uma camada dedicada, evitando controllers inchados.|service;regras de negócio;baixo acoplamento|criar services usados pelos controllers|regras principais estão no service;controllers ficaram mais enxutos;fluxo está claro|Por que regra de negócio no service melhora manutenção?;Como reconhecer lógica que ainda está no lugar errado?
4|Criar camada de repositories|study,architecture,refactor|Isolar acesso aos dados para facilitar troca de implementação no futuro, inclusive a ida para banco.|repository;acesso a dados;abstração simples|criar repository em memória para tasks|services não manipulam array diretamente;repository tem responsabilidade clara;a abstração não ficou artificial|Por que vale criar repository mesmo antes do banco?;O que seria um repository exagerado neste estágio?
4|Explicar fluxo route -> controller -> service -> repository|study,architecture,docs|Consolidar o entendimento das camadas descrevendo o caminho de uma requisição dentro da aplicação.|route;controller;service;repository;fluxo de requisição|escrever explicação curta usando um endpoint real da API|explicação está correta;cada camada foi descrita com sua responsabilidade;há um exemplo concreto|O que entra e sai de cada camada?;Onde uma validação de regra de negócio deveria acontecer?
5|Adicionar Zod ao projeto|study,architecture,good-first-task|Introduzir uma biblioteca de schema validation para parar de confiar em payload arbitrário vindo do cliente.|Zod;schema validation;validação de entrada|instalar Zod e preparar uso nos endpoints de tasks|biblioteca está configurada;há ao menos um ponto de integração planejado;a escolha foi compreendida|Por que validar no backend mesmo com frontend?;O que um schema resolve melhor do que ifs soltos?
5|Criar schemas de validação de tarefas|study,architecture|Definir contratos explícitos para criação e atualização de tarefas usando schemas reutilizáveis.|Zod;schemas;safeParse;payload|criar schema de create task e update task|payload inválido é detectado;create e update têm regras coerentes;schemas estão legíveis|O que muda entre schema de criação e schema de atualização?;Quando optional faz sentido?
5|Criar AppError|study,architecture|Criar um tipo de erro esperado para diferenciar falhas de negócio de bugs inesperados.|custom error;AppError;status code|criar classe AppError com mensagem e status|erros de negócio podem ser lançados com clareza;o código evita respostas improvisadas;a classe está simples|O que é um erro esperado?;Por que nem todo erro deve virar 500?
5|Criar middleware centralizado de erros|study,architecture|Concentrar o tratamento de erro do Express em um único lugar para manter consistência.|middleware de erro Express;next;tratamento central|adicionar middleware de erro ao fluxo da aplicação|erros passam pelo middleware;respostas ficam consistentes;a aplicação não repete try/catch desnecessário sem motivo|O que o middleware central melhora?;Onde ele deve ser registrado no Express?
5|Padronizar respostas de erro|study,architecture,docs|Definir um formato previsível de erro para facilitar consumo da API e debugging.|status codes;payload de erro;consistência|ajustar respostas para seguirem um formato único|clientes recebem estrutura consistente;404 400 e 500 ficam distinguíveis;documentação foi atualizada se necessário|Por que formato consistente ajuda o frontend e o debugging?;Quais campos mínimos uma resposta de erro deve ter?
6|Instalar e configurar Prisma|study,database|Preparar o projeto para usar ORM e persistência real a partir do módulo de banco.|Prisma;ORM;schema.prisma;init|instalar Prisma e inicializar a configuração do projeto|Prisma foi inicializado;schema existe;comandos principais foram entendidos|O que o Prisma adiciona ao projeto?;Qual o papel do schema.prisma?
6|Criar model Task|study,database|Representar a entidade Task no schema do Prisma com campos coerentes ao estágio atual da API.|model Task;campos;tipos;banco relacional|definir model Task no schema Prisma|model está consistente com a API;campos essenciais foram mapeados;a modelagem faz sentido|Quais campos uma tarefa precisa persistir?;Por que id e datas importam?
6|Criar primeira migration|study,database|Gerar a primeira migration para materializar a modelagem da tabela de tarefas no banco.|migration;SQL;estado do banco|criar e aplicar primeira migration do projeto|migration foi criada;base foi atualizada;você entende o que mudou no banco|O que uma migration registra?;Por que editar tabela manualmente não substitui bem esse fluxo?
6|Substituir repository em memória por Prisma|study,database,refactor|Trocar a implementação de acesso a dados mantendo o restante da aplicação o mais estável possível.|repository;Prisma Client;persistência|adaptar repository de tasks para usar Prisma Client|dados deixam de depender de array em memória;a API continua funcional;a troca de infraestrutura ficou isolada|O que a camada de repository facilitou nesta troca?;Quais diferenças surgem entre memória e banco real?
6|Configurar .env.example|study,database,docs|Documentar variáveis de ambiente mínimas para facilitar setup reprodutível do projeto.|.env;DATABASE_URL;configuração local|criar .env.example com variáveis necessárias|arquivo exemplo está claro;setup local ficou mais fácil;nenhum segredo real foi versionado|Por que versionar .env.example e não .env?;Qual a utilidade de DATABASE_URL?
7|Adicionar filtro por done|study,database|Permitir filtragem de tarefas concluídas ou pendentes na listagem.|query params;filtro booleano|adicionar suporte a ?done=true e ?done=false|filtro funciona de forma previsível;parâmetro é interpretado corretamente;a documentação foi atualizada|Por que query params fazem sentido para filtros?;Como tratar valores inválidos?
7|Adicionar busca por title|study,database|Permitir busca textual simples por título de tarefa para melhorar a utilidade da listagem.|search;query params;busca textual|adicionar suporte a ?search=texto em GET /tasks|busca retorna itens compatíveis;comportamento está documentado;não há ambiguidade básica na regra|Busca deve ser case sensitive neste estágio?;O que precisa ficar claro na documentação da busca?
7|Adicionar paginação|study,database|Evitar retorno ilimitado e introduzir leitura paginada de tarefas.|page;pageSize;limit;offset|adicionar paginação baseada em page e pageSize|retorno respeita página e tamanho;parâmetros são validados;há comportamento padrão definido|Por que paginação importa mesmo em projeto pequeno?;Qual a diferença entre page/pageSize e limit/offset?
7|Adicionar ordenação|study,database|Permitir controle de ordenação dos resultados da listagem.|sort;order;asc;desc|adicionar suporte a sort e order em GET /tasks|ordenação funciona com campos permitidos;direção é respeitada;valores inválidos são tratados|Quais campos devem poder ordenar?;Por que validar o campo sort?
7|Retornar meta de paginação|study,database,docs|Incluir metadados úteis para o cliente navegar pelos resultados paginados.|meta;total;totalPages|retornar objeto meta com page pageSize total e totalPages|estrutura de resposta está consistente;metadados batem com o resultado;documentação reflete o formato|Como o cliente sabe se existe próxima página?;Por que separar data e meta ajuda?
8|Criar model User|study,database|Adicionar a entidade de usuário para representar quem usa e possui tarefas.|model User;email;campos;restrições|definir model User no Prisma|model está coerente;campos essenciais foram escolhidos;há preparação para autenticação futura|Quais campos mínimos um usuário precisa?;Por que email costuma ser único?
8|Relacionar Task com User|study,database|Conectar tarefas a usuários usando relacionamento 1:N para introduzir ownership real.|relação 1:N;foreign key;userId|adicionar relação entre Task e User no schema e na aplicação|tarefas ficam vinculadas a usuário;integridade relacional funciona;a modelagem está clara|O que a foreign key garante?;O que significa dizer que um usuário possui várias tarefas?
8|Criar endpoints de usuários|study,database|Expor CRUD básico de leitura e criação de usuários necessário para o domínio da aplicação.|POST /users;GET /users;GET /users/:id|criar endpoints de criação e consulta de usuários|endpoints respondem corretamente;status codes fazem sentido;modelo de usuário está integrado|O que um endpoint de criação de usuário precisa validar?;Quais dados devem ou não voltar na resposta?
8|Criar endpoint para listar tarefas de um usuário|study,database|Permitir visualizar as tarefas associadas a um usuário específico.|relacionamentos;GET /users/:id/tasks|criar rota para listar tarefas de um usuário|rota funciona com usuário existente;404 é tratado quando necessário;relação está sendo usada corretamente|Por que essa rota reforça o entendimento de relacionamento?;Quando listar por usuário faz mais sentido do que filtro genérico?
8|Impedir email duplicado|study,database|Garantir unicidade de email para preservar integridade dos usuários.|unique constraint;validação de domínio|configurar restrição e tratamento adequado para email duplicado|cadastro duplicado é bloqueado;erro devolvido é claro;a regra está documentada se necessário|Por que unicidade é regra de domínio importante?;O banco sozinho resolve a experiência de erro?
9|Criar registro de usuário com hash de senha|study,auth|Implementar cadastro seguro de usuário armazenando senha com hash e não em texto puro.|bcrypt;hash de senha;salt|criar rota de registro com hash de senha|senha não é salva em texto puro;cadastro funciona;resposta não vaza dado sensível|Por que hash é obrigatório?;O que o bcrypt está protegendo?
9|Criar login com JWT|study,auth|Permitir autenticação de usuário e emissão de token para acesso às rotas protegidas.|login;JWT;Bearer Token|criar rota de login que devolve token|credenciais válidas geram token;credenciais inválidas são tratadas;token pode ser usado depois|O que o token representa?;Quais dados não devem ir dentro do JWT?
9|Criar middleware de autenticação|study,auth|Ler e validar o token Bearer para proteger rotas da API.|middleware;Authorization header;req.user|criar middleware que autentica e popula req.user|rotas protegidas bloqueiam acesso sem token;req.user fica disponível;erros de autenticação são claros|O que o middleware precisa validar?;Por que req.user simplifica o restante do fluxo?
9|Criar rota GET /me|study,auth|Disponibilizar uma rota simples para consultar o usuário autenticado atual.|rota protegida;req.user;/me|criar endpoint GET /me|rota retorna usuário autenticado;requer token;resposta está coerente com o contexto|Por que /me é útil em APIs autenticadas?;O que ela economiza do lado do cliente?
9|Fazer tarefas pertencerem ao usuário autenticado|study,auth|Parar de confiar em userId vindo do body e usar a identidade autenticada para criação de tarefas.|ownership;req.user;segurança|ajustar criação de tarefa para usar usuário autenticado|cliente não escolhe arbitrariamente o dono da tarefa;task fica vinculada ao usuário correto;fluxo está seguro|Por que aceitar userId no body vira problema após autenticação?;O que muda no contrato da rota?
10|Adicionar role USER/ADMIN|study,auth|Representar papéis básicos para diferenciar permissões entre usuários comuns e administradores.|roles;USER;ADMIN|adicionar role ao modelo e fluxo de autenticação|roles estão persistidas;há valor padrão para usuário comum;o código usa a informação de role|O que uma role modela?;Quando introduzir role faz sentido?
10|Implementar ownership em tarefas|study,auth|Restringir acesso e alteração de tarefas ao dono do recurso, salvo exceções definidas para admin.|ownership;autorização;proteção de recurso|proteger leitura e alteração de tarefas com base no usuário dono|usuário comum não acessa tarefa alheia;regras estão consistentes;casos negativos foram testados manualmente|O que ownership protege?;Em qual camada essa regra deve ser aplicada?
10|Permitir visão admin|study,auth|Dar ao admin uma visão ampliada sem enfraquecer as restrições do usuário comum.|admin;visão geral;autorização|liberar acessos administrativos necessários às rotas gerais|admin consegue enxergar visão global;usuário comum continua restrito;as diferenças estão claras|Quais rotas um admin deve ter a mais?;Como evitar privilégio maior do que o necessário?
10|Diferenciar respostas 401 e 403|study,auth,docs|Tornar a semântica de segurança da API mais clara distinguindo ausência de autenticação de falta de permissão.|401;403;auth errors|ajustar respostas e documentação para usar 401 e 403 corretamente|sem token retorna 401;sem permissão retorna 403;documentação reflete a diferença|Quando usar 401?;Quando usar 403?;Por que confundir os dois atrapalha debug?
11|Configurar Vitest ou Jest|study,tests|Preparar a suíte de testes automatizados do projeto escolhendo a ferramenta base.|Vitest;Jest;runner de testes|instalar e configurar um runner de testes|testes podem ser executados localmente;configuração está documentada;a escolha foi entendida|Quais critérios usar para escolher a ferramenta?;O que o runner faz por você?
11|Configurar Supertest|study,tests|Adicionar ferramenta para testar endpoints HTTP sem depender de teste manual.|Supertest;teste de API|instalar e integrar Supertest com a aplicação|é possível testar rotas da API por código;a integração com o app funciona;há base pronta para os próximos testes|Por que Supertest é útil para API?;Qual a diferença entre testar app e testar server?
11|Criar testes de autenticação|study,tests,auth|Cobrir cadastro, login e proteção básica de rotas autenticadas.|register;login;token;401|criar testes para fluxo de autenticação|cadastro e login são testados;acesso sem token é bloqueado;os testes são legíveis|Quais cenários mínimos autenticam o módulo?;O que não deve depender de ordem de execução?
11|Criar testes de tarefas|study,tests|Cobrir criação e leitura de tarefas no fluxo principal da API.|teste de API;tasks|criar testes para criar e consultar tarefas|fluxo principal de tasks está coberto;testes são reproduzíveis;o setup está controlado|Que comportamento central de tasks precisa de mais confiança?;O teste está explicando bem o cenário?
11|Criar testes de autorização|study,tests,auth|Garantir por teste que um usuário não acessa ou altera recurso de outro usuário sem permissão.|authorization;403;ownership|criar testes para acesso negado e visão admin|casos de permissão estão cobertos;403 é validado;regras críticas ficam protegidas|Qual cenário melhor prova ownership?;Como testar admin e usuário comum sem confusão?
12|Criar Dockerfile|study,docker|Empacotar a aplicação para execução em container com um build simples e compreensível.|Dockerfile;image;container|criar Dockerfile da API|imagem pode ser construída;arquivo está simples;passos fazem sentido|O que o Dockerfile descreve?;Quais arquivos precisam entrar na imagem?
12|Criar docker-compose.yml com PostgreSQL|study,docker,database|Orquestrar API e banco localmente para facilitar o setup reprodutível.|docker compose;service;PostgreSQL|criar docker-compose.yml com serviços da API e do banco|serviços sobem juntos;a rede entre eles funciona;a base local está reproduzível|O que o compose coordena?;Por que separar serviços ajuda?
12|Configurar DATABASE_URL para Docker|study,docker,database|Ajustar a conexão do banco para funcionar corretamente no ambiente em container.|DATABASE_URL;env;rede Docker|configurar variáveis e hostname corretos para o compose|API conecta no banco dentro do compose;variáveis estão documentadas;não há configuração hardcoded incorreta|Por que localhost pode deixar de funcionar dentro do container?;Como o nome do serviço ajuda?
12|Documentar execução com docker compose|study,docker,docs|Explicar como subir e usar a aplicação via Docker para reduzir atrito de setup.|docker compose up;documentação de ambiente|adicionar instruções de execução com Docker no README|passos estão claros;outra pessoa consegue subir o ambiente;a documentação cita dependências e comandos|O README explica o suficiente para alguém sem contexto?;Quais passos geram mais atrito no setup?
13|Melhorar README com setup completo|study,docs|Atualizar o README para refletir o estado mais maduro da API e do ambiente.|README;setup;execução local|reforçar instruções de instalação execução e variáveis de ambiente|README ficou completo e direto;setup está atualizado;não há lacunas óbvias para quem chega|O que ainda faltaria para alguém rodar sem te perguntar nada?;O setup está sequencial e claro?
13|Documentar endpoints com exemplos|study,docs|Adicionar exemplos concretos de request e response para facilitar consumo e teste da API.|endpoints;JSON;exemplos|documentar endpoints principais com exemplos|exemplos batem com a implementação;há clareza de payload e resposta;uso da API fica mais rápido|Por que exemplo concreto ajuda mais do que descrição vaga?;Quais endpoints mais precisam de exemplo?
13|Documentar autenticação Bearer|study,docs,auth|Explicar como obter e usar o token Bearer para acessar rotas protegidas.|Bearer Token;Authorization header;/auth/login|adicionar seção de autenticação na documentação|fluxo login -> token -> uso em rota protegida está claro;headers estão exemplificados;a documentação evita ambiguidade|Qual é o formato correto do header Authorization?;O que uma pessoa nova precisa saber para testar rotas protegidas?
13|Avaliar Swagger/OpenAPI|study,docs|Investigar se faz sentido adicionar documentação gerada ou manter documentação manual neste estágio.|Swagger;OpenAPI;tradeoffs de documentação|registrar uma decisão simples sobre adotar ou não Swagger agora|há análise objetiva de custo e benefício;a decisão foi documentada;o estágio do projeto foi considerado|Quando Swagger ajuda de verdade?;Quando seria peso desnecessário para a trilha?
14|Instalar TypeScript|study,typescript|Preparar o ambiente para migração gradual do projeto de JavaScript para TypeScript.|TypeScript;dependências;ferramentas|instalar TypeScript e dependências básicas de execução|dependências estão instaladas;projeto está pronto para iniciar migração;a decisão de ferramentas está clara|O que o TypeScript adiciona ao projeto?;Por que migrar gradualmente?
14|Configurar tsconfig|study,typescript|Definir a configuração base de compilação e checagem de tipos do projeto.|tsconfig;compilerOptions|criar tsconfig coerente para a API|configuração compila o projeto;opções principais foram entendidas;o setup está documentado|Quais opções do tsconfig mais impactam o projeto?;Por que entender a configuração importa?
14|Migrar entrada da aplicação para TypeScript|study,typescript|Começar a migração pelo ponto de entrada para validar o novo fluxo com menor risco.|app.ts;server.ts;execução TypeScript|migrar arquivos de entrada para TypeScript|aplicação continua subindo;pipeline TypeScript funciona;a migração inicial ficou controlada|Por que começar pela entrada pode ser um bom passo?;O que muda na execução do projeto?
14|Criar DTOs|study,typescript|Representar contratos de entrada e saída com tipos explícitos para melhorar clareza da aplicação.|DTO;types;interfaces|criar DTOs principais usados pela API|contratos ficaram mais claros;tipos são úteis e não decorativos;há coerência entre payload e tipo|O que um DTO comunica?;Onde DTO ajuda mais no backend?
14|Tipar services e repositories|study,typescript|Aplicar tipagem nas camadas centrais para reduzir erro e melhorar manutenção.|types;services;repositories|tipar assinaturas de services e repositories|camadas principais estão tipadas;a tipagem melhora entendimento;o uso de any foi evitado|Que tipo de erro a tipagem ajuda a evitar?;Como saber se a tipagem está realmente útil?
15|Reorganizar projeto por módulos|study,architecture,typescript,refactor|Mudar a estrutura do projeto para agrupar código por domínio e não só por tipo técnico.|arquitetura modular;feature based|planejar e executar a reorganização da estrutura|estrutura final ficou mais clara;imports foram ajustados;a aplicação continua funcionando|O que muda entre organizar por camada e por módulo?;Quando essa mudança passa a fazer sentido?
15|Criar modules/tasks|study,architecture,typescript,refactor|Agrupar o domínio de tarefas em um módulo próprio com seus arquivos relacionados próximos.|modules/tasks;domínio tasks|mover arquivos de tasks para modules/tasks|código de tasks está coeso;a navegação melhorou;o módulo ficou claro|Quais arquivos realmente pertencem ao domínio tasks?;O que não deveria ir para este módulo?
15|Criar modules/users|study,architecture,typescript,refactor|Agrupar o domínio de usuários em um módulo próprio para reduzir espalhamento de responsabilidade.|modules/users;domínio users|mover arquivos de users para modules/users|código de users está agrupado;módulo está coerente;imports continuam corretos|O que muda junto no domínio users?;Como essa organização ajuda manutenção futura?
15|Criar modules/auth|study,architecture,typescript,auth,refactor|Agrupar autenticação e autorização em um módulo próprio, mantendo separação clara do restante.|modules/auth;auth module|mover arquivos de autenticação para modules/auth|módulo auth concentra o que lhe pertence;dependências estão claras;fluxo continua funcionando|O que pertence ao módulo auth e o que pertence a users?;Como evitar acoplamento confuso entre módulos?
15|Organizar shared, config e database|study,architecture,typescript,refactor|Fechar a arquitetura modular com pastas transversais bem delimitadas e sem virar depósito genérico.|shared;config;database|organizar arquivos comuns e infraestrutura nessas pastas|cada pasta tem responsabilidade clara;shared não virou lixeira;infraestrutura ficou fácil de localizar|O que merece estar em shared?;Como evitar que config e database misturem responsabilidades?
16|Documentar convenção de commits|study,docs|Consolidar o uso de Conventional Commits como parte do fluxo profissional do repositório.|Conventional Commits;feat;fix;docs;refactor;chore;test|documentar convenção de commits no README ou docs|convenção está clara;há exemplos práticos;a equipe consegue reutilizar a regra|O que um commit deve comunicar?;Por que padronização de commits ajuda revisão e histórico?
16|Documentar convenção de branches|study,docs|Formalizar a convenção de branches por issue para manter rastreabilidade no projeto.|branch naming;issue por branch|documentar padrão de nomenclatura de branches|padrão está claro;há exemplos;convenção conecta branch com issue|Por que incluir o número da issue na branch ajuda?;Que problema branch genérica costuma causar?
16|Abrir PR seguindo template|study,docs|Praticar abertura de PR com descrição completa e aderente ao template do repositório.|pull request;template;descrição de PR|abrir um PR real seguindo o template|PR usa o template;há passos de teste;há registro de aprendizado e dúvidas|O que não pode faltar em um bom PR?;Como um PR pequeno facilita review?
16|Praticar revisão e ajustes|study,docs|Vivenciar o ciclo de review com feedback e nova iteração até o merge.|code review;ajustes;revisão|registrar ajustes após review em um PR da trilha|feedback foi incorporado;histórico de ajustes ficou claro;o processo foi seguido até o merge|Como reagir a review pedindo mudanças?;O que diferencia ajuste técnico de ajuste de clareza?
16|Escrever retrospectiva do aprendizado|study,docs|Fechar a trilha com uma retrospectiva que registre evolução, dificuldades e próximos passos.|retrospectiva;aprendizados;próximos passos|escrever retrospectiva curta ao final da trilha|texto registra ganhos reais;há honestidade sobre dificuldades;próximos estudos ficaram claros|O que você consegue fazer agora que não conseguia no início?;Quais tópicos ainda precisam de reforço?
EOF

  log "Setup concluído."
  if [[ "$PROJECT_READY" == "true" ]]; then
    log "Project configurado: $PROJECT_TITLE (#$PROJECT_NUMBER)"
    warn "Os status do Project v2 podem precisar de ajuste manual na interface do GitHub: Backlog, Ready, In Progress, In Review, Needs Changes e Done."
  else
    warn "Project não configurado automaticamente. Labels, milestones e issues foram criadas normalmente."
  fi
}

main "${1:-}"
