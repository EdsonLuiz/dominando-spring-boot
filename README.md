**Visão Geral**
- **Stack:** Spring Boot 3, Java 21, Maven Wrapper
- **API base:** `http://localhost:8080`
- **Testes HTTP:** Hurl (`.hurl` em `hurl/`)

**Pré‑requisitos**
- Java 21 (se for empacotar/rodar localmente com Maven)
- Docker (opcional, recomendado para rodar os testes Hurl)

**Rodar a API**
- Com Maven Wrapper (dev):
  - `./mvnw spring-boot:run`
- Empacotar e executar o JAR:
  - `./mvnw -DskipTests package`
  - `java -jar target/demo-0.0.1-SNAPSHOT.jar`

Endpoints de exemplo:
- `GET /v1/customers`
- `GET /v1/customers/filter?name=Edson`

**Rodar testes Hurl (via Docker — recomendado)**
- Certifique-se de que a API está rodando em `http://localhost:8080`.
- Linux (acesso ao host via `--network host`):
  - `docker run --rm --network host -v "$PWD/hurl:/work" -w /work ghcr.io/orange-opensource/hurl:latest --test .`
  - Explicação: monta `hurl/` no contêiner, define `/work` e roda todos os `.hurl` recursivamente.
- macOS/Windows (sem `--network host`):
  - Em contêineres, `localhost` aponta para o contêiner, não para o host. Duas opções:
    - Edite os arquivos `.hurl` para usar `http://host.docker.internal:8080` no lugar de `http://localhost:8080`; então execute:
      - `docker run --rm -v "$PWD/hurl:/work" -w /work ghcr.io/orange-opensource/hurl:latest --test .`
    - Ou rode o Hurl instalado localmente (veja próxima seção).

Executar subconjuntos:
- Apenas `hurl/start/`:
  - Linux: `docker run --rm --network host -v "$PWD/hurl:/work" -w /work ghcr.io/orange-opensource/hurl:latest --test start/`
  - macOS/Windows: (ajuste o host para `host.docker.internal` nos arquivos, ou use Hurl local).

**Rodar testes Hurl (Hurl instalado localmente)**
- Instale o Hurl conforme a doc oficial (https://hurl.dev)
- Execute a API e depois:
  - Todos os testes: `hurl --test hurl/`
  - Apenas `start`: `hurl --test hurl/start/`
  - Usando glob recursivo: `hurl --test --glob "hurl/**/*.hurl"`

**Dicas**
- Se os testes falharem por conexão, verifique:
  - API ativa em `http://localhost:8080`
  - Uso de `--network host` (Linux) ao rodar o Hurl em contêiner
  - Em macOS/Windows, preferir `host.docker.internal` dentro do contêiner
  - Logs do Spring Boot no terminal para status/portas

