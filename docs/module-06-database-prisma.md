# Módulo 6 — Banco de dados e persistência

## Objetivo

Trocar o armazenamento em memória por persistência real usando banco de dados relacional e Prisma.

## Por que este módulo entra agora

Até aqui a API já tem fluxo HTTP, organização mínima e tratamento de erro. O próximo passo é resolver uma limitação real: dados em memória desaparecem ao reiniciar a aplicação e não representam um sistema de verdade.

## Tópicos para estudar

- banco relacional
- tabela
- coluna
- linha
- chave primária
- chave estrangeira
- SQL básico
- ORM
- Prisma
- `schema.prisma`
- migration
- Prisma Client
- `.env`
- `DATABASE_URL`

## Termos de busca recomendados

- `banco relacional conceitos básicos`
- `primary key foreign key sql`
- `o que é orm`
- `prisma getting started node`
- `schema prisma migration client`
- `database_url env node`

## Perguntas que você precisa saber responder

1. Quais limitações existem em armazenar dados apenas em memória?
2. O que é uma chave primária?
3. Para que serve uma migration?
4. O que o Prisma Client gera para a aplicação?
5. Qual a responsabilidade do arquivo `schema.prisma`?
6. Por que variáveis de ambiente entram neste momento?

## Entrega esperada

Substituir o array em memória por persistência real com Prisma, usando SQLite ou PostgreSQL.

Escopo mínimo:

- instalar e configurar Prisma
- criar model `Task`
- gerar a primeira migration
- trocar repository em memória por repository usando Prisma
- adicionar `.env.example`

## Critérios de aceite

- tarefas persistem após reiniciar a aplicação
- model `Task` está mapeada no `schema.prisma`
- migration foi criada e aplicada
- repository deixa de depender de array local
- configuração de ambiente está documentada

## Sugestões de prática

- criar uma tarefa, reiniciar a API e verificar se ela continua existindo
- consultar a tabela diretamente para entender o dado persistido
- comparar o repository em memória com o repository usando Prisma
- explicar por que o ORM não elimina a necessidade de entender SQL

## O que observar neste estágio

Persistência muda a forma de pensar o sistema. A API deixa de ser apenas demonstração e passa a operar sobre estado durável, o que exige mais cuidado com modelagem e dados.
