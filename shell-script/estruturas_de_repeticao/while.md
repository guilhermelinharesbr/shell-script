# WHILE

---

### Sumário 

- [Definição](#definição)
- [Estrutura básica](#estrutura-básica)
- [Exemplos](#exemplos)

---

### Definição

Em Shell Script, o laço **while** repete um bloco de comandos enquanto a condição (ou comando de teste) continuar verdadeira, ou seja, enquanto o código de saída (_exit status_) for **0**.

Diferente do `for`, que costuma percorrer uma lista ou intervalo conhecido, o `while` é ideal quando você não sabe exatamente quantas repetições vão acontecer até que algo mude (um contador atingir um limite, um serviço responder, uma linha acabar em um arquivo ou um loop ficar rodando continuamente).


---

### Estrutura básica

Estrutura básica do `while`:

```bash
#!/bin/sh

while [ condição ]; do
    # comandos executados enquanto a condição for verdadeira (exit status 0)
done
```

Como funciona cada parte dessa estrutura:

- `while [ condição ]`: executa o teste ou comando antes de cada repetição. Se retornar 0 (verdadeiro), o shell entra no laço; se retornar diferente de 0 (falso), sai dele.
- `do`: marca o início do bloco de comandos que será repetido.
- `done`: encerra o laço while.

Obs: o `do` pode ficar na linha de baixo sem `;`, ou na mesma linha após `;`.

---

### Exemplos

**Ex1**. O contador começa em 1 e aumenta 1 a cada volta usando `$((contador + 1))`. Quando chega a 6, a condição `[ "$contador" -le 5 ]` passa a ser _falsa_ e o laço termina.:

```bash
#!/bin/sh

contador=1

while [ "$contador" -le 5 ]; do
    echo "Contagem atual: $contador"
    contador=$((contador + 1))
done
```

Resultado:
```bash
Contagem atual: 1
Contagem atual: 2
Contagem atual: 3
Contagem atual: 4
Contagem atual: 5
```

--

**Ex2**. O while avalia o comando `ping`, com `!` negando o resultado, enquanto o ping falhar, ele espera e tenta de novo:

```bash
#!/bin/sh

while ! ping -c 1 -W 1 192.168.1.201 >/dev/null 2>&1; do
    echo "Aguardando 10.0.0.201 responder..."
    sleep 2
done

echo "Host 192.168.1.201 online!"
```

Resultado:
```bash
Aguardando 192.168.1.201 responder...
Aguardando 192.168.1.201 responder...
Aguardando 192.168.1.201 responder...
Host 192.168.1.201 online!
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
