# Rinha de Backend 2024 Q1 - Ambiente Base

Esta pasta e o ponto de partida para voce implementar a proxima Rinha depois da 2023: **Rinha de Backend 2024/Q1**.

O repositorio oficial foi clonado ao lado desta pasta:

```txt
../oficial-2024
https://github.com/zanfranceschi/rinha-de-backend-2024-q1
```

## Contexto Do Desafio

O tema da edicao 2024/Q1 e controle de concorrencia em operacoes de credito e debito, chamadas no desafio de "crebitos".

Voce precisa expor uma API HTTP com dois endpoints:

```txt
POST /clientes/:id/transacoes
GET  /clientes/:id/extrato
```

Clientes iniciais obrigatorios:

| id | limite | saldo inicial |
| -- | ------ | ------------- |
| 1 | 100000 | 0 |
| 2 | 80000 | 0 |
| 3 | 1000000 | 0 |
| 4 | 10000000 | 0 |
| 5 | 500000 | 0 |

O cliente `6` nao deve existir, porque o teste oficial valida retorno `404` para ele.

## Regras Principais

- `POST /clientes/:id/transacoes` recebe `valor`, `tipo` e `descricao`.
- `valor` e inteiro positivo em centavos.
- `tipo` deve ser `c` para credito ou `d` para debito.
- `descricao` deve ter de 1 a 10 caracteres.
- Debito nao pode deixar o saldo menor que `-limite`.
- Transacao valida retorna `200` com `limite` e novo `saldo`.
- Cliente inexistente retorna `404`.
- Payload invalido ou debito sem limite retorna `422`.
- `GET /clientes/:id/extrato` retorna saldo atual e ate as 10 ultimas transacoes.

## Estrutura Criada

```txt
rinha-backend-2024-go/
+-- api/
|   +-- Dockerfile
|   +-- go.mod
|   +-- main.go
+-- db/
|   +-- init.sql
+-- docker-compose.yml
+-- nginx.conf
+-- README.md
```

O `api/main.go` e apenas um stub executavel. Ele sobe, tem `/health`, e deixa os endpoints oficiais marcados como `501 Not Implemented` para voce implementar.

O `db/init.sql` ja contem uma sugestao minima de tabelas e os 5 clientes iniciais obrigatorios.

## Rodar

Se a porta `9999` estiver livre:

```bash
docker compose up --build
```

A API fica em:

```txt
http://localhost:9999
```

Neste momento sua 2023 esta usando a porta `9999`. Para trabalhar na 2024, pare a 2023 antes ou altere temporariamente a porta publicada no `docker-compose.yml`.

Para resetar o banco:

```bash
docker compose down -v
docker compose up --build
```

## Onde Implementar

Comece por [api/main.go](/home/arthursalmoria/dev/rinha/rinha-backend-2024-go/api/main.go).

Sugestao de ordem:

1. Conectar no Postgres usando `DATABASE_URL`.
2. Implementar validacao do payload de transacao.
3. Implementar debito/credito com controle de concorrencia.
4. Implementar extrato com saldo atual e ultimas 10 transacoes.
5. Rodar os testes oficiais em `../oficial-2024/load-test`.
