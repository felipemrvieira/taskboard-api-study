# Módulo 0 — Setup

## Objetivo

Montar a base operacional do projeto e garantir que o estagiário consegue navegar no terminal, entender a estrutura mínima de um projeto Node.js e executar o fluxo básico com Git.

## Por que este módulo entra primeiro

Antes de aprender API, é preciso saber preparar e operar o ambiente. Sem terminal, sem Git e sem noção de estrutura de projeto, qualquer etapa seguinte vira tentativa e erro.

## Tópicos para estudar

- terminal básico
- comandos `cd`, `ls`, `pwd`, `mkdir`, `touch`, `cat`, `clear`
- Node.js
- npm
- `package.json`
- `package-lock.json`
- `dependencies` vs `devDependencies`
- scripts npm
- `node_modules`
- `.gitignore`
- Git básico
- `git init`, `git status`, `git add`, `git commit`, `git log`, `git diff`, `git branch`
- README inicial

## Termos de busca recomendados

- `comandos básicos terminal linux`
- `o que é package.json`
- `diferença dependencies e devDependencies`
- `o que é node_modules`
- `git status add commit log diff`
- `como funciona .gitignore`

## Perguntas que você precisa saber responder

1. O que o `package.json` representa em um projeto Node.js?
2. Por que `node_modules` não deve ir para o Git?
3. Qual a diferença entre dependência de runtime e dependência de desenvolvimento?
4. Para que servem scripts npm?
5. O que `git status` responde?
6. Qual a diferença entre `git diff` e `git log`?
7. O que um README inicial precisa comunicar?

## Entrega esperada

Projeto Node básico com:

- `package.json`
- `src/index.js`
- `README.md`
- `.gitignore`

Além disso, o estagiário deve conseguir:

- navegar entre pastas pelo terminal
- rodar o projeto com `npm run dev`
- criar um commit inicial com mensagem clara

## Critérios de aceite

- projeto roda localmente sem erro
- `npm run dev` executa o arquivo inicial
- estrutura de pastas está organizada
- `.gitignore` evita versionar arquivos desnecessários
- README explica o propósito do projeto
- histórico Git mostra ao menos um commit inicial coerente

## Sugestões de prática

- criar uma pasta de teste fora do projeto e praticar `mkdir`, `touch`, `ls` e `cat`
- abrir o `package.json` e explicar cada campo principal com suas palavras
- executar `git status` antes e depois de editar um arquivo
- usar `git diff` para entender exatamente o que mudou

## O que observar neste estágio

O objetivo não é sofisticar a aplicação. O objetivo é dominar o básico do ambiente para que a atenção futura fique nos conceitos de backend, e não em travas operacionais.
