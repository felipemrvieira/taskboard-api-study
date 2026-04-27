# Módulo 12 — Docker e ambiente local

## Objetivo

Padronizar a execução local da API e do banco com Docker para reduzir diferenças de ambiente.

## Por que este módulo entra agora

Depois que a API já depende de banco, testes e configuração de ambiente, fica importante tornar a subida do projeto mais reproduzível. Docker entra para reduzir “na minha máquina funciona”.

## Tópicos para estudar

- Docker
- container
- image
- Dockerfile
- Docker Compose
- service
- volume
- network
- PostgreSQL com Docker
- env em container

## Termos de busca recomendados

- `docker conceitos básicos image container`
- `dockerfile node api`
- `docker compose postgres node`
- `volumes networks docker basics`
- `environment variables docker compose`

## Perguntas que você precisa saber responder

1. Qual a diferença entre image e container?
2. Para que serve um `Dockerfile`?
3. O que o `docker compose` orquestra?
4. Por que volume importa para banco de dados?
5. Como a API encontra o PostgreSQL dentro da rede Docker?

## Entrega esperada

- criar `Dockerfile`
- criar `docker-compose.yml` com API e PostgreSQL
- configurar `DATABASE_URL` para ambiente em container
- documentar execução com `docker compose up`

## Critérios de aceite

- API sobe em container
- PostgreSQL sobe em container
- a aplicação conecta no banco corretamente
- documentação de uso local está clara

## Sugestões de prática

- subir apenas o banco primeiro e validar conexão
- comparar execução local nativa com execução em container
- inspecionar logs dos containers para entender falhas de ambiente

## O que observar neste estágio

Docker aqui não é fim em si. Ele entra para tornar o setup mais confiável e mais próximo de um fluxo profissional compartilhável.
