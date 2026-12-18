# Shebang

---

### Sumário 

- [Definição](#definição)
- [Exemplos](#exemplos)

---

### Definição

A **shebang** (ou hashbang) é a primeira linha de um arquivo de script, começando com os caracteres #! seguidos pelo caminho de um interpretador, como:

`#!/bin/bash` ou `#!/bin/sh`

Ela serve para dizer ao sistema operacional (no Linux/Unix) qual programa deve executar o arquivo quando roda-se diretamente (por exemplo, `./meu_script.sh`), em vez de depender do shell atual em que o comando está sendo digitado.

Por que ela importa na prática:
- **Define o interpretador certo**: Garante que o código seja lido pelo `bash`, `sh`, `python3`, etc., mesmo que você esteja dentro de outro shell ou que o shell padrão do sistema seja diferente (por exemplo, dash ou zsh).
- **Melhora a portabilidade com `env`**: Escrever `#!/usr/bin/env bash` costuma ser mais portável entre distribuições do que chumbá-lo em `/bin/bash`, porque o `env` localiza o `bash` conforme o `PATH` do ambiente.
- **Permite execução direta**: Combinada com permissão de execução (`chmod +x script.sh`), permite chamar `./script.sh` sem precisar escrever `bash script.sh` toda vez. (Se você rodar explicitamente `bash script.sh`, o `bash` já assume a execução, mas a shebang continua valendo quando o arquivo é executado diretamente.)

Cuidados comuns:
- **Tem de ser a linha 1**: Se houver uma linha em branco ou espaço antes de #!, o kernel não a reconhece como shebang e o arquivo pode ser interpretado no shell atual.
- **Quebra de linha Unix (LF)**: Se o arquivo for editado ou salvo no Windows com `CRLF (\r\n)`, o interpretador pode falhar com erros estranhos de caminho (como `bash: /usr/bin/env bash\r: No such file or directory`).

Diferenças entre `#!/bin/bash` e `#!/usr/bin/env bash`:

| Aspecto | `#!/bin/bash` | `#!/usr/bin/env bash` |
| :--- | :--- | :--- |
| Como encontra o `bash` | Aponta diretamente para o caminho fixo `/bin/bash`. | Pede ao `env` para procurar o primeiro `bash` disponível no `PATH`. |
| Portabilidade | Funciona na maioria das distros Linux, mas pode falhar em sistemas onde o `bash` fica em outro lugar (como `/usr/local/bin/bash` no FreeBSD/macOS via Homebrew). | Muito mais portável entre Linux, macOS e ambientes com `PATH` customizado. |
| Segurança / Previsibilidade | Mais previsível em scripts de sistema/cron, porque não depende do `PATH` do usuário. | Se alguém tiver um `bash` customizado antes no `PATH`, esse será usado. |
| Passar flags extras | Aceita flags direto (ex.: `#!/bin/bash -e`). | No Linux tradicional, `#!/usr/bin/env bash -e` falha porque tudo após `env` vira um único argumento (precisaria de `env -S`). |

---

### Exemplos

No script abaixo foi definado na primeira linha a shebang apontando diretamente para o caminho fixo /bin/bash:
```bash
#!/bin/bash

echo "Olá Mundo!"
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
