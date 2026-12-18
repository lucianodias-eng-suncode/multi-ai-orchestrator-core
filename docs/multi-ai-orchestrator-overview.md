# multi-ai-orchestrator-core

## English

Practical, didactic summary with direct analogies and the essential commands to run it.

**multi-ai-orchestrator-core**

Makes several AIs work in sync.

Quick analogy: The conductor of the orchestra.

Repository: https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core

### What it does / Purpose

A Python library that coordinates several AI providers working on the same resources. It gives each resource an exclusive lease so only one worker proceeds at a time, tries fallback providers in a set order when one fails, and writes an audit log in which every row is chained to the previous one with SHA-256, so any later edit is detected.

### Simple analogy

Think of an orchestra conductor (or a football coach). You have a pianist, a violinist and a drummer (several different AIs). If everyone plays whatever they like whenever they like, it is just noise. The conductor raises the baton and says: "Now it is the piano's turn, then the drums come in", so the music comes out perfectly.

### How to run / Where and commands

- **Where:** Locally (Python 3.11+, standard library only, no API keys) or in Docker/CI.
- **Commands:**

```bash
git clone https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core
cd multi-ai-orchestrator-core
python3 demo.py                              # offline demo with simulated providers
python3 -m unittest discover -s tests -t .   # run the tests
```

---

## Français

Résumé pratique et didactique, avec des analogies directes et les commandes essentielles pour le lancer.

**multi-ai-orchestrator-core**

Fait travailler plusieurs IA en synchronie.

Analogie rapide : Le chef d'orchestre.

Dépôt: https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core

### Ce que ça fait / Objectif

Une bibliothèque Python qui coordonne plusieurs fournisseurs d'IA travaillant sur les mêmes ressources. Elle donne à chaque ressource un bail exclusif pour qu'un seul travailleur avance à la fois, essaie des fournisseurs de repli dans un ordre défini quand l'un échoue, et écrit un journal d'audit où chaque ligne est chaînée à la précédente avec SHA-256, de sorte que toute modification ultérieure est détectée.

### Analogie simple

Pensez à un chef d'orchestre (ou à un entraîneur de football). Vous avez un pianiste, un violoniste et un batteur (plusieurs IA différentes). Si chacun joue ce qu'il veut quand il veut, ce n'est que du bruit. Le chef lève la baguette et dit : « Maintenant c'est au tour du piano, puis la batterie entre », et la musique sort parfaite.

### Comment l'exécuter / Où et commandes

- **Où :** En local (Python 3.11+, bibliothèque standard uniquement, sans clé d'API) ou dans Docker/CI.
- **Commandes :**

```bash
git clone https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core
cd multi-ai-orchestrator-core
python3 demo.py                              # démo hors ligne avec des fournisseurs simulés
python3 -m unittest discover -s tests -t .   # lancer les tests
```

---

## Português (Brasil)

Resumo prático e didático, com analogias diretas e os comandos essenciais para colocar para rodar.

**multi-ai-orchestrator-core**

Faz várias IAs trabalharem em sincronia.

Analogia didática rápida: O maestro da orquestra.

Repositório: https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core

### O que faz / Propósito

Uma biblioteca Python que coordena vários provedores de IA trabalhando nos mesmos recursos. Dá a cada recurso uma reserva exclusiva (lease), para que só um trabalhador avance por vez, tenta provedores reserva numa ordem definida quando um falha, e grava um registro de auditoria em que cada linha é encadeada à anterior com SHA-256, de modo que qualquer edição posterior é detectada.

### Analogia simples

Pense em um maestro de orquestra (ou técnico de futebol). Você tem um pianista, um violinista e um baterista (várias IAs diferentes). Se todos tocarem o que quiserem na hora que quiserem, vira barulho. O maestro aponta a batuta e diz: "Agora é a vez do piano, depois entra a bateria", garantindo que a música saia perfeita.

### Como rodar / Onde e comandos

- **Onde:** Localmente (Python 3.11+, só biblioteca padrão, sem chave de API) ou em Docker/CI.
- **Comandos:**

```bash
git clone https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core
cd multi-ai-orchestrator-core
python3 demo.py                              # demonstração offline com provedores simulados
python3 -m unittest discover -s tests -t .   # roda os testes
```

---

## Lëtzebuergesch

Praktesch an didaktesch Zesummefaassung, mat direkten Analogien an de wichtegste Befehler fir et ze starten.

**multi-ai-orchestrator-core**

Mécht, datt méi KIen synchron schaffen.

Séier didaktesch Analogie: Den Dirigent vum Orchester.

Repository: https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core

### Wat et mécht / Zweck

Eng Python-Bibliothéik, déi verschidde KI-Ubidder koordinéiert, déi un de selwechte Ressourcen schaffen. Si gëtt all Ressource en exklusiven Leasing, sou datt just een Aarbechter gläichzäiteg viru geet, probéiert Ersatz-Ubidder an enger festgeluechter Reiefolleg, wann een ausfält, a schreift e Prüfprotokoll, an deem all Zeil mat SHA-256 un déi viraus verkette ass, sou datt all spéider Ännerung erkannt gëtt.

### Einfach Analogie

Denkt un e Dirigent vun engem Orchester (oder un en Trainer). Dir hutt e Pianist, e Geiger an e Schlagzeuger (méi verschidde KIen). Wann jidderee spillt, wat e wëll a wéini e wëll, gëtt et just Kaméidi. De Dirigent hieft de Staf an seet: „Elo ass d'Piano drun, duerno kënnt d'Schlagzeug dobäi“, sou datt d'Musek perfekt erauskënnt.

### Wéi et leeft / Wou a Befehler

- **Wou:** Lokal (Python 3.11+, nëmmen Standardbibliothéik, keng API-Schlësselen) oder a Docker/CI.
- **Befehler:**

```bash
git clone https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core
cd multi-ai-orchestrator-core
python3 demo.py                              # Offline-Demo mat simuléierten Ubidder
python3 -m unittest discover -s tests -t .   # d'Tester lafe loossen
```
