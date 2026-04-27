# Módulo 14 — TypeScript

## Objetivo

Migrar progressivamente a API para TypeScript para melhorar segurança de tipos, manutenção e clareza de contratos internos.

## Por que este módulo entra agora

TypeScript rende mais quando o projeto já tem alguma complexidade. Entrar cedo demais pode desviar o foco dos fundamentos; entrar tarde demais pode tornar a migração mais dolorosa. Aqui ele faz sentido.

## Tópicos para estudar

- TypeScript
- types
- interfaces
- optional properties
- union types
- type inference
- `any` vs `unknown`
- `tsconfig`
- `tsc`
- `tsx`
- DTO
- tipagem de services e repositories

## Termos de busca recomendados

- `typescript basics node backend`
- `interface vs type typescript`
- `any vs unknown`
- `tsconfig node project`
- `tsx run typescript`
- `dto backend typescript`

## Perguntas que você precisa saber responder

1. O que o TypeScript adiciona ao JavaScript?
2. Quando `type` e `interface` podem ser usados?
3. Por que `any` deve ser evitado?
4. O que é inferência de tipo?
5. Onde DTO ajuda no backend?
6. Como tipar service e repository melhora manutenção?

## Entrega esperada

Migrar a API para TypeScript, de forma progressiva e controlada.

Escopo mínimo:

- instalar TypeScript
- configurar `tsconfig`
- migrar entrada da aplicação
- criar DTOs necessários
- tipar services e repositories

## Critérios de aceite

- projeto compila com TypeScript
- arquivos principais foram migrados
- tipagem melhora legibilidade em vez de atrapalhar
- não há excesso de `any`

## Sugestões de prática

- migrar um módulo por vez
- comparar um service sem tipo e com tipo
- usar erro de compilação como ferramenta de aprendizado

## O que observar neste estágio

TypeScript não substitui entendimento de regra. Ele ajuda a tornar contratos mais explícitos e reduz uma classe inteira de erro, mas exige disciplina para não virar tipagem decorativa.
