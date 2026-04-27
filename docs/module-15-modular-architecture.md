# Módulo 15 — Organização modular

## Objetivo

Reorganizar a aplicação por domínio, agrupando responsabilidades por feature em vez de apenas por tipo técnico.

## Por que este módulo entra agora

Depois de crescer em recursos, a organização por camadas tende a espalhar arquivos relacionados entre várias pastas. A arquitetura modular entra para aproximar código que muda junto.

## Tópicos para estudar

- organização por módulo/domínio
- feature-based folder structure
- `shared`
- `config`
- `database`
- `modules/tasks`
- `modules/users`
- `modules/auth`
- evitar `shared` como lixeira
- arquitetura simples sem overengineering

## Termos de busca recomendados

- `feature based folder structure backend`
- `modular architecture node`
- `shared folder anti pattern`
- `domain modules backend`
- `simple modular monolith`

## Perguntas que você precisa saber responder

1. O que muda entre organizar por camada e organizar por domínio?
2. Quando a pasta `shared` ajuda e quando ela atrapalha?
3. O que significa dizer que dois arquivos mudam juntos?
4. Como evitar que modularização vire overengineering?

## Entrega esperada

Reorganizar para:

```text
src/
├── config/
├── database/
├── modules/
│   ├── auth/
│   ├── users/
│   └── tasks/
├── shared/
├── app.ts
└── server.ts
```

## Critérios de aceite

- código de `tasks`, `users` e `auth` está agrupado por módulo
- `config` e `database` têm responsabilidades claras
- `shared` contém apenas utilidades genuinamente compartilhadas
- a navegação do projeto ficou mais simples

## Sugestões de prática

- mapear quais arquivos pertencem ao domínio de cada módulo antes de mover
- justificar cada item colocado em `shared`
- revisar se a reorganização não quebrou imports ou testes

## O que observar neste estágio

Arquitetura modular deve aumentar clareza de manutenção. Se a reorganização tornar a leitura pior, o objetivo foi perdido.
