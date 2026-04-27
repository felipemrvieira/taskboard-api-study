# Módulo 5 — Validação e tratamento de erros

## Objetivo

Introduzir validação de entrada e um fluxo consistente de tratamento de erros para a API.

## Por que este módulo entra agora

Até aqui a API já recebe dados e executa regras. O próximo passo natural é parar de confiar cegamente no que chega pela requisição. Uma API profissional precisa rejeitar payload inválido com clareza e distinguir erro esperado de falha inesperada.

## Tópicos para estudar

- validação de entrada
- schema validation
- Zod
- `safeParse`
- middleware de erro Express
- `AppError`
- erro esperado vs erro inesperado
- formato consistente de erro

## Termos de busca recomendados

- `zod validation express`
- `safeParse zod`
- `express error middleware`
- `custom error class node js`
- `http error response pattern`
- `expected error vs unexpected error backend`

## Perguntas que você precisa saber responder

1. Por que validar entrada no backend mesmo que o frontend valide?
2. O que o `safeParse` retorna?
3. Quando um erro deve virar `400 Bad Request`?
4. Qual a diferença entre um erro de negócio e um bug?
5. O que um middleware central de erro melhora?
6. Por que padronizar resposta de erro ajuda quem consome a API?

## Entrega esperada

Adicionar:

- validação com Zod
- schemas de payload das tarefas
- classe `AppError`
- middleware centralizado de erro
- padrão consistente para respostas de erro

## Critérios de aceite

- payload inválido retorna erro previsível
- erros de regra usam `AppError` ou padrão equivalente
- erros inesperados não vazam detalhes desnecessários
- middleware central concentra tratamento de falhas
- formato de erro é consistente entre rotas

## Sugestões de prática

- enviar payload sem `title` e validar resposta
- enviar tipo incorreto para um campo e observar a mensagem
- diferenciar um `404` por tarefa inexistente de um `500` por falha inesperada
- comparar o código antes e depois de centralizar erros

## O que observar neste estágio

Este módulo ensina uma virada importante: backend não é só “funcionar quando tudo vem certo”. Backend bom também falha de forma controlada, legível e útil para quem consome a API.
