# Tiny Dungeon 2e - Custom Ollama Model

This project aims to run an LLM trained with the roles of the Tiny Dungeon 2nd Edition.

# Running it

```bash
$ cp TRAINING-DATA.md.sample TRAINING-DATA.md
$ cp .env-sample .env
```

You might want to update some data from `TRAINING-DATA.md` and/or `.env`

```
$ docker compose up --build -d
```

And you should be able to perform requests in a REST api
```
$ curl http://localhost:11434/api/generate -d '"'"'{"model":"td2e-gamemaster","prompt":"Create a medium threat goblin enemy"}'"'"
```
