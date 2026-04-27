# taskboard-api-study

Repositório guia para uma trilha prática de estudos em backend com Node.js, Express e APIs REST. A proposta é evoluir uma API de tarefas e chamados internos módulo por módulo, com foco em fundamentos, autonomia e rotina de trabalho próxima da realidade de time.

## Objetivo da trilha

Este projeto foi desenhado para um estagiário estudar de forma independente, usando o próprio repositório como material principal. A ideia é aprender o motivo de cada decisão técnica, não apenas copiar framework ou receita pronta.

Ao longo da trilha, a API começa simples, com Node.js puro e dados em memória, e evolui gradualmente até chegar a uma API mais organizada, com persistência, autenticação, testes, Docker, documentação forte e arquitetura modular.

## Visão geral do projeto guia

Domínio da aplicação: uma API de tarefas e chamados internos.

Evolução esperada da API:

- início com estrutura Node.js mínima e execução por terminal
- funções puras em JavaScript para manipular tarefas em memória
- entendimento de HTTP e contrato REST antes de subir servidor
- primeira API com Express e CRUD em memória
- organização em camadas
- validação e tratamento de erros
- persistência com Prisma e banco relacional
- filtros, paginação e ordenação
- usuários, autenticação e autorização
- testes automatizados
- Docker, documentação e TypeScript
- reorganização por módulos e consolidação de boas práticas

## Como rodar

Pré-requisitos:

- Node.js instalado
- npm instalado

Passos:

```bash
npm install
npm run dev
```

Saída esperada:

```bash
Taskboard API Study started
```

## Como funciona o fluxo de estudo

1. Ler o README para entender a trilha completa.
2. Abrir `docs/learning-path.md` para ver o mapa geral.
3. Escolher a próxima issue do módulo atual.
4. Ler o documento do módulo correspondente em `docs/`.
5. Estudar os tópicos recomendados e responder as perguntas da issue.
6. Implementar uma entrega pequena e objetiva.
7. Abrir PR usando o template do repositório.
8. Ajustar o código com base no review.
9. Fazer merge e seguir para a próxima issue.

## Como usar issues

Cada issue representa uma unidade pequena de estudo e implementação. O objetivo não é abrir uma branch para um módulo inteiro, e sim para uma tarefa rastreável.

Cada issue deve responder:

- qual é o objetivo da tarefa
- o que precisa ser estudado
- qual entrega é esperada
- quais critérios de aceite precisam ser atendidos
- quais perguntas o estagiário precisa saber responder

Uso recomendado no dia a dia:

- mover a issue para `Ready` quando estiver pronta para começar
- mover para `In Progress` ao abrir a branch
- mover para `In Review` ao abrir PR
- mover para `Needs Changes` se o review pedir ajustes
- mover para `Done` após merge

## Como abrir branches

Abra sempre uma branch por issue.

Convenção recomendada:

```text
<tipo>/<numero-da-issue>-<descricao-curta>
```

Exemplos:

```text
feat/10-criar-servidor-express
docs/7-contrato-inicial-api
refactor/22-criar-camada-services
test/55-testes-autenticacao
```

## Como abrir PRs

Cada PR deve ser pequeno o suficiente para revisão rápida.

Boas práticas:

- referenciar a issue no PR
- explicar o que foi feito
- listar como testar
- registrar o que aprendeu
- apontar dúvidas reais
- evitar misturar várias tarefas não relacionadas

Exemplo de título de PR:

```text
feat: implementa GET /tasks em memória
```

Exemplo de descrição de PR:

```md
## O que foi feito

- criada rota GET /tasks
- adicionada lista em memória de tarefas
- retornado JSON com status 200

## Como testar

1. rodar `npm run dev`
2. acessar `GET /tasks`

## O que aprendi

- diferença entre rota e regra de negócio
- uso de `res.json()`

## Dúvidas

- quando devo usar controller separado?

Closes #13
```

## Como o mentor deve revisar

O papel do mentor neste projeto é guiar, revisar e destravar, não entregar a solução pronta.

Foco recomendado de revisão:

- clareza de raciocínio
- aderência à issue
- entendimento dos fundamentos
- nomeação de arquivos, funções e rotas
- simplicidade da solução
- consistência com o estágio atual da trilha
- perguntas respondidas no PR

Checklist de revisão do mentor:

- a entrega atende os critérios de aceite?
- a solução está simples para o estágio atual?
- houve cópia de complexidade desnecessária?
- o estagiário demonstrou entendimento do que implementou?
- a organização do código prepara bem o próximo módulo?

## Módulos da trilha

- [ ] Módulo 0 — Setup, terminal, Node.js, npm e Git
- [ ] Módulo 1 — JavaScript essencial para backend
- [ ] Módulo 2 — HTTP e APIs REST
- [ ] Módulo 3 — Primeira API com Express
- [ ] Módulo 4 — Organização em camadas
- [ ] Módulo 5 — Validação e tratamento de erros
- [ ] Módulo 6 — Banco de dados e persistência
- [ ] Módulo 7 — Filtros, busca, paginação e ordenação
- [ ] Módulo 8 — Usuários e relacionamentos
- [ ] Módulo 9 — Autenticação
- [ ] Módulo 10 — Autorização e permissões
- [ ] Módulo 11 — Testes automatizados
- [ ] Módulo 12 — Docker e ambiente local
- [ ] Módulo 13 — Documentação da API
- [ ] Módulo 14 — TypeScript
- [ ] Módulo 15 — Organização modular
- [ ] Módulo 16 — Boas práticas de desenvolvimento

## Convenção de branches

Formatos recomendados:

- `feat/<issue>-<descricao>`
- `fix/<issue>-<descricao>`
- `docs/<issue>-<descricao>`
- `refactor/<issue>-<descricao>`
- `test/<issue>-<descricao>`
- `chore/<issue>-<descricao>`

## Convenção de commits

Use Conventional Commits desde o início.

Tipos principais:

- `feat`: nova funcionalidade
- `fix`: correção de bug
- `refactor`: refatoração sem mudança funcional
- `docs`: documentação
- `test`: testes
- `chore`: tarefa de manutenção

Exemplos:

```text
feat: cria estrutura inicial do projeto
docs: adiciona fluxo de estudo no README
refactor: separa funcoes de tasks em modulo proprio
test: adiciona casos de autenticacao
```

## Exemplo de issue

```md
## Objetivo

Implementar a rota GET /health para confirmar que a API está no ar.

## Tópicos para estudar

- Express
- app.get
- status code 200
- res.json

## Entrega esperada

- rota GET /health respondendo com JSON

## Critérios de aceite

- servidor sobe sem erro
- rota responde 200
- resposta é em JSON

## Perguntas para responder

1. Qual a diferença entre disponibilidade da API e regra de negócio?
2. Por que uma rota de health costuma ser útil?
```

## Status final esperado da API

Ao final da trilha, a expectativa é ter uma API com estas características:

- Node.js com Express
- arquitetura modular simples
- persistência com Prisma e PostgreSQL
- autenticação com JWT
- autorização com ownership e role
- filtros, paginação e ordenação
- testes automatizados
- execução local com Docker
- documentação suficiente para outro desenvolvedor rodar e usar
- fluxo de trabalho com issue, branch, commit, PR, review e merge

## Documentação complementar

- `docs/learning-path.md`
- `docs/module-00-setup.md`
- `docs/module-01-javascript.md`
- `docs/module-02-http-rest.md`
- `docs/module-03-express.md`
- `docs/module-04-architecture-layers.md`
- `docs/module-05-validation-errors.md`
- `docs/module-06-database-prisma.md`
- `docs/module-07-filters-pagination.md`
- `docs/module-08-users-relationships.md`
- `docs/module-09-authentication.md`
- `docs/module-10-authorization.md`
- `docs/module-11-tests.md`
- `docs/module-12-docker.md`
- `docs/module-13-documentation.md`
- `docs/module-14-typescript.md`
- `docs/module-15-modular-architecture.md`
- `docs/module-16-dev-practices.md`

## GitHub Projects

O script `scripts/setup-github-learning-path.sh` tenta criar labels, milestones, issues e um Project chamado `Taskboard API Learning Path`.

Status sugeridos para o board:

- `Backlog`
- `Ready`
- `In Progress`
- `In Review`
- `Needs Changes`
- `Done`

Dependendo da configuração da conta e do tipo de Project v2 disponível, pode ser necessário ajustar manualmente os status na interface do GitHub após a criação do board. Isso é esperado e está documentado no script.
