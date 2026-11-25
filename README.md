# Vulture

**Vulture** is a Falcon-inspired HTTP/1.1 web framework written in [Stricta](https://github.com/lucianmarin/stricta).

## Features
- **Falcon-style routing**: static paths, `{param}` string segments, and `{id:int}` integer-validated segments.
- **Request & Response**: URL-decoded query params (`get_param`, `get_param_as_int`), path params, lowercase headers, JSON media parsing/serialization (`get_media()`, `resp.media`), cookies, and status constants (`HTTP_200`–`HTTP_500`).
- **Hooks / Middleware**: `add_before_hook` (with `resp.complete = True` short-circuiting) and `add_after_hook`.
- **Multi-threaded HTTP/1.1 server**: `vulture.serve(app, port=8000)` using POSIX sockets + pthreads.
- **In-process `TestClient`**: `simulate_get`, `simulate_post`, `simulate_put`, `simulate_delete`.

## Run Tests
```bash
make test
```
