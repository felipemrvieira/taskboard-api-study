# Módulo 1 — JavaScript essencial para backend

## Objetivo

Dominar o JavaScript necessário para manipular dados no backend antes de introduzir HTTP, Express e banco de dados.

## Por que este módulo entra agora

Uma API backend passa boa parte do tempo lendo dados, transformando objetos, validando entradas e decidindo regras. Se a base de linguagem estiver fraca, o framework vira muleta e confusão.

## Tópicos para estudar

- `let`, `const`, `var`
- tipos primitivos
- `null` vs `undefined`
- arrays
- objetos
- funções
- arrow functions
- `map`, `filter`, `find`, `some`, `every`, `reduce`
- destructuring
- spread operator
- módulos CommonJS ou ESM
- `async/await`
- `Promise`
- `try/catch`

## Termos de busca recomendados

- `javascript let const var diferença`
- `javascript null vs undefined`
- `javascript arrays objetos backend`
- `javascript map filter find reduce exemplos`
- `javascript destructuring spread`
- `javascript modules commonjs esm`
- `javascript async await promise try catch`

## Perguntas que você precisa saber responder

1. Quando usar `const` e quando usar `let`?
2. Qual a diferença entre alterar um array e retornar um novo array?
3. Quando `map` faz sentido e quando `filter` faz mais sentido?
4. O que `find` retorna se nada for encontrado?
5. O que muda entre `null` e `undefined`?
6. O que uma função pura evita?
7. Para que `try/catch` serve no backend?
8. O que `async/await` melhora em relação a `.then()`?

## Entrega esperada

Criar funções para manipular tarefas em memória:

- `listTasks()`
- `findTaskById(id)`
- `createTask(data)`
- `updateTask(id, data)`
- `deleteTask(id)`
- `markTaskAsDone(id)`

Essas funções ainda não precisam estar expostas por HTTP. O foco é regra e manipulação de dados.

## Critérios de aceite

- funções funcionam sem Express
- os dados são manipulados em memória
- a estrutura de uma tarefa é consistente
- a leitura do código está simples
- não há lógica desnecessariamente acoplada
- o estagiário consegue explicar por que escolheu determinados métodos de array

## Sugestões de prática

- criar uma lista de tarefas local e praticar `find`, `map` e `filter`
- implementar a mesma atualização de tarefa de duas formas e comparar legibilidade
- testar funções manualmente com `console.log`
- separar responsabilidades entre manipulação de dados e exibição no terminal

## O que observar neste estágio

Evite pensar em banco, rota ou middleware agora. O objetivo é ganhar segurança com dados, funções e fluxo de execução, porque isso vai aparecer em todos os módulos seguintes.
