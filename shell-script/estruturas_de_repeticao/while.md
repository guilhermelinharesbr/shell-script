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

--

Cuidados essenciais na sintaxe:

- **Garantir evolução da condição**: se a variável de controle não mudar ou se o comando testado nunca alterar seu código de saída, o while vira um _loop infinito_.
- **Aritmética moderna**: prefira `$((contador + 1))` em vez de comandos externos antigos como `expr` para somar ou subtrair contadores.
- **Operadores numéricos vs. de texto**: use `-eq`, `-ne`, `-gt`, `-lt`, `-ge`, `-le` para números inteiros dentro de `[ ... ]`, e `=` / `!=` para cadeias de texto.
- **Espaços dentro de** `[ ... ]`: deixe espaço após `[` e antes de `]`, por exemplo, `[ "$uso" -ge 75 ]`. Colar"deixar junto" os colchetes na expressão gera erro de sintaxe.
- **Aspas nas variáveis**: sempre escrever `"$variavel"` dentro de `[ ... ]` para evitar falhas quando a variável estiver vazia ou tiver espaços.
- **Posição de `continue` e `break`**: qualquer comando colocado depois de `continue` na mesma iteração não será executado, isso é crítico em `while` e `until` se a atualização do contador vier depois do `continue`, causando _loop infinito_.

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
