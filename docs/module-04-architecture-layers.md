# Módulo 4 — Organização em camadas

## Objetivo

Refatorar a API para separar responsabilidades e preparar a base para crescer sem virar um único arquivo confuso.

## Por que este módulo entra agora

Depois que a primeira API funciona, começam a aparecer sinais de acoplamento: rota tratando regra, regra acessando dados diretamente, respostas misturadas com lógica. Este módulo entra para organizar sem exagerar.

## Tópicos para estudar

- separação de responsabilidades
- route
- controller
- service
- repository
- regra de negócio
- baixo acoplamento
- coesão
- organização simples

## Termos de busca recomendados

- `backend layers controller service repository`
- `separation of concerns backend`
- `low coupling high cohesion`
- `express architecture simple layers`
- `business rules in service`

## Perguntas que você precisa saber responder

1. O que cada camada deve fazer?
2. Por que controller não deve concentrar regra de negócio?
3. Quando o repository faz sentido mesmo usando memória?
4. O que é acoplamento alto na prática?
5. O que torna um código coeso?
6. Qual o fluxo ideal entre rota, controller, service e repository?

## Entrega esperada

Refatorar a API para a estrutura:

```text
src/
├── app.js
├── server.js
├── routes/
├── controllers/
├── services/
├── repositories/
└── errors/
```

## Critérios de aceite

- rotas apenas recebem e encaminham requisições
- controllers coordenam entrada e saída da ação
- services concentram regras de negócio
- repositories concentram acesso aos dados
- estrutura segue simples e sem camadas vazias
- o estagiário consegue explicar o fluxo completo de uma requisição

## Sugestões de prática

- escolher uma rota e descrever em texto por quais arquivos ela passa
- mover uma regra do controller para o service e comparar a clareza
- testar se a mudança de estrutura não quebrou o comportamento anterior
- evitar criar abstrações que ainda não têm uso claro

## O que observar neste estágio

Arquitetura aqui deve ser instrumento de clareza, não de status. O objetivo é deixar o crescimento previsível, não simular um sistema corporativo complexo antes da hora.
