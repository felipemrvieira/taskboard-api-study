# Módulo 11 — Testes automatizados

## Objetivo

Introduzir testes automatizados para reduzir regressões e aumentar a confiança na evolução da API.

## Por que este módulo entra agora

Com autenticação, autorização e banco, o sistema já tem fluxo suficiente para quebrar de maneiras menos óbvias. Teste manual deixa de ser suficiente para manter segurança de mudança.

## Tópicos para estudar

- teste unitário
- teste de integração
- teste de API
- Vitest ou Jest
- Supertest
- `describe`, `it`, `expect`
- setup/teardown
- banco de teste

## Termos de busca recomendados

- `vitest api test express`
- `jest supertest express`
- `integration test node api`
- `test database setup teardown`
- `describe it expect basics`

## Perguntas que você precisa saber responder

1. Qual a diferença entre teste unitário e teste de integração?
2. O que o Supertest facilita?
3. Por que setup e teardown importam?
4. Como evitar que teste dependa do estado do ambiente?
5. O que vale mais neste estágio: quantidade ou confiança dos testes?

## Entrega esperada

Criar testes para:

- criar usuário
- login
- criar tarefa autenticado
- bloquear tarefa sem token
- bloquear acesso a tarefa de outro usuário
- validar erro de payload

## Critérios de aceite

- suíte de testes executa localmente
- casos principais de autenticação e autorização estão cobertos
- payload inválido é testado
- testes são legíveis e reproduzíveis

## Sugestões de prática

- começar por um teste simples de health ou cadastro
- falhar um teste primeiro para entender o comportamento esperado
- manter os testes pequenos e independentes
- revisar se os nomes dos testes explicam o cenário

## O que observar neste estágio

Teste bom documenta comportamento e protege refatoração. O objetivo não é inflar cobertura artificialmente, e sim garantir confiança nas regras centrais da API.
