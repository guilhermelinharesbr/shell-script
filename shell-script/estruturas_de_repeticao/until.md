# UNTIL

---

### Sumário 

- [Definição](#definição)
- [Estrutura básica](#estrutura-básica)
- [Exemplos](#exemplos)

---

### Definição

Em Shell Script, o laço **until** é uma estrutura de repetição que executa um bloco de comandos enquanto a **condição for falsa** (ou seja, enquanto o comando/teste retornar um _exit status diferente de 0_) e para assim que a condição se tornar verdadeira (exit status 0).

Na prática, ele funciona como o **oposto direto do `while`**:

- **while**: repete enquanto der certo (0).
- **until**: repete até dar certo (0).


---

### Estrutura básica

Estrutura básica do `until`:

```bash
#!/bin/sh

until [ condição ]; do
    # comandos executados enquanto a condição for falsa (exit status != 0)
done
```

Como funciona cada parte dessa estrutura:

- `until [ condição ]` ou `until comando`: avalia o teste ou comando antes de cada repetição. Enquanto o retorno for diferente de `0` (`falso`), o laço continua; quando retornar `0` (`verdadeiro`), ele termina.
- `do`: abre o bloco de comandos que será repetido.
- `done`: fecha o laço until.

Obs: o `do` pode ficar na linha de baixo sem `;`, ou na mesma linha após `;`.

--

Cuidados essenciais na sintaxe:

- **Lógica invertida em relação ao `while`**: o until continua enquanto a condição for falsa (status diferente de `0`) e para assim que virar verdadeira (status `0`). É muito comum errar o sentido do sinal (`-gt` vs. `-le`) ou confundir a condição de parada.
- **Evitar negação dupla confusa**: se você já está usando until, geralmente não precisa de `!` negando a condição, escrever `until ping ...` já significa "até o ping dar certo".
- **Espaços dentro de** `[ ... ]`: deixe espaço após `[` e antes de `]`, por exemplo, `[ "$uso" -ge 75 ]`. Colar"deixar junto" os colchetes na expressão gera erro de sintaxe.
- **Aspas nas variáveis**: sempre escrever `"$variavel"` dentro de `[ ... ]` para evitar falhas quando a variável estiver vazia ou tiver espaços.
- **Posição de `continue` e `break`**: qualquer comando colocado depois de `continue` na mesma iteração não será executado, isso é crítico em `while` e `until` se a atualização do contador vier depois do `continue`, causando _loop infinito_.

---

### Exemplos

**Ex1**. O `until` é ideal para situações em que você quer dizer "repita até o arquivo aparecer", sem precisar escrever negação `!`:

```bash
#!/bin/sh

arquivo="/tmp/pronto.txt"

until [ -f "$arquivo" ]; do
    echo "Aguardando $arquivo existir..."
    sleep 2
done

echo "Arquivo encontrado!"
```

Resultado:
```bash
Aguardando /tmp/pronto.txt existir...
Aguardando /tmp/pronto.txt existir...
Aguardando /tmp/pronto.txt existir...
Aguardando /tmp/pronto.txt existir...
Arquivo encontrado!
```

Obs: Após criar o arquivo via `touch /tmp/pronto.txt` o laço until foi encerrado.

--

**Ex2**. O `until` avalia o comando `ping`, enquanto o ping falhar (retorno diferente de 0), o until continua tentando. Assim que o host responder (0), o laço termina:

```bash
#!/bin/sh

until ping -c 1 -W 1 192.168.1.201 >/dev/null 2>&1; do
    echo "Aguardando 192.168.1.201 responder ao ping..."
    sleep 2
done

echo "Host 192.168.1.201 online!"
```

Resultado:
```bash
Aguardando 192.168.1.201 responder ao ping...
Aguardando 192.168.1.201 responder ao ping...
Aguardando 192.168.1.201 responder ao ping...
Host 192.168.1.201 online!
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
