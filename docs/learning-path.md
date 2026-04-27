# Learning Path

## Visão geral

Esta trilha foi organizada para ensinar backend por camadas de complexidade. A ordem dos módulos não é aleatória: cada etapa prepara a base conceitual da próxima.

O foco do projeto não é aprender a decorar comandos de framework. O foco é entender como uma API nasce, evolui, fica legível, ganha persistência, segurança, testes e organização.

## Como estudar

Fluxo recomendado por issue:

1. Leia a issue inteira.
2. Abra o documento do módulo correspondente.
3. Pesquise os termos sugeridos.
4. Tente explicar os conceitos com suas palavras antes de codar.
5. Implemente a entrega pedida.
6. Valide os critérios de aceite.
7. Abra um PR pequeno e objetivo.

## Ritmo esperado

Cada módulo deve ser quebrado em tarefas pequenas. O objetivo é gerar histórico de aprendizado real:

- uma issue por objetivo claro
- uma branch por issue
- commits curtos e legíveis
- PR pequeno para revisão
- ajustes após feedback

## Mapa da evolução técnica

### Módulo 0

Base operacional: terminal, Node.js, npm, Git e estrutura mínima do projeto.

### Módulo 1

Base de linguagem: JavaScript suficiente para manipular dados e escrever funções puras.

### Módulo 2

Base de protocolo: HTTP, REST, verbos, status codes e contrato da API antes da implementação.

### Módulo 3

Primeiro servidor real com Express e CRUD em memória.

### Módulo 4

Primeira refatoração estrutural: separar responsabilidades sem exagerar na arquitetura.

### Módulo 5

Entrada de dados e erros deixam de ser improvisados e passam a ser tratados com padrão.

### Módulo 6

Saída do mundo em memória para persistência real com banco de dados e Prisma.

### Módulo 7

A API deixa de ser apenas funcional e passa a ficar mais útil para consumo real com filtros, busca e paginação.

### Módulo 8

Modelagem relacional: usuários e tarefas deixam explícita a relação entre entidades.

### Módulo 9

Autenticação: a API passa a reconhecer identidade de quem está fazendo a requisição.

### Módulo 10

Autorização: além de saber quem é o usuário, a API passa a decidir o que ele pode fazer.

### Módulo 11

Testes: a confiança da evolução deixa de depender só de teste manual.

### Módulo 12

Docker: ambiente local mais reproduzível e mais próximo de um cenário profissional.

### Módulo 13

Documentação: a API precisa ser consumível por outra pessoa, não apenas por quem escreveu.

### Módulo 14

TypeScript: ganho de segurança e legibilidade na evolução do código.

### Módulo 15

Arquitetura modular: organização por domínio, sem transformar a base em um labirinto.

### Módulo 16

Boas práticas de desenvolvimento: consolidar um fluxo profissional de trabalho.

## Regra de ouro da trilha

Se um conceito ainda não entrou no módulo atual, evite antecipá-lo sem necessidade. Aprender backend também envolve saber respeitar o nível de complexidade adequado para cada momento.

## Resultado esperado

No final da trilha, o estagiário deve conseguir:

- ler e navegar em documentação técnica
- rodar uma API localmente
- explicar o contrato HTTP de uma API REST
- implementar endpoints com Express
- organizar código em camadas e depois por módulos
- persistir dados com Prisma
- aplicar autenticação e autorização
- escrever testes automatizados
- usar Git, issues e PRs com mais autonomia
