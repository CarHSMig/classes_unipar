# Ruby · Padrão State e Labirinto

Dois exercícios em **Ruby puro** (sem gems), reunidos num menu de terminal.

<img src="https://img.shields.io/badge/Ruby-CC342D?logo=ruby&logoColor=white" alt="Ruby"> <img src="https://img.shields.io/badge/design%20pattern-State-6E4AFF" alt="State pattern">

## 1. Rastreamento de pacotes · padrão State

Simula o ciclo de vida de uma encomenda. Cada estado é uma classe e sabe para qual estado pode avançar,
sem `if`/`case` espalhados no objeto principal.

```
Received ──▶ InTransit ──▶ Delivered
```

| Arquivo | Papel |
|---|---|
| `state.rb` | Comportamento padrão compartilhado pelos estados (`receive`, `ship`, `deliver`, `track`) |
| `received.rb`, `in_transit.rb`, `delivered.rb` | Estados concretos e suas transições |
| `package.rb` | Contexto: o pacote delega o comportamento ao estado atual |

## 2. Jogo de labirinto

Jogo de terminal (`maze.rb`): o jogador se move com **W/A/S/D** até encontrar a saída.

## Como rodar

```bash
git clone https://github.com/CarHSMig/classes_unipar.git
cd classes_unipar
ruby main.rb
```

Exercícios do curso de Análise e Desenvolvimento de Sistemas · UNIPAR.
