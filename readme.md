## crawl4ai env

Minimal helper repo for running the `unclecode/crawl4ai` container.

### Setup

1. Copy the example env file and edit credentials.

```sh
cp dotllm.env.example .llm.env
```

2. Start the service.

```sh
make up
```

### Usage

```sh
make logs
make URL=https://example.com crawl
```

### Notes

- `.llm.env` is ignored by git; keep secrets there.
- The container exposes port `11235` on the host.

### Endpoints

- If you open the firewall for that port (ex: `11235`), you can access the Web UI at `http://localhost:11235`.
- Swagger UI is available at `http://localhost:11235/docs`.
