# IF, ELIF e ELSE

---

### Sumário 

- [Definição](#definição)
- [Estrutura básica](#estrutura-básica)
- [Exemplos](#exemplos)

---

### Definição

Em Shell Script (especialmente no _bash_, padrão na maioria das distribuições Linux), as estruturas **if**, **elif** e **else** servem para tomar decisões com base no código de saída (exit status) de um comando ou no resultado de uma condição.

Uma particularidade importante do Shell em relação a linguagens como Python ou C é que o if avalia comandos, e não apenas expressões booleanas. No Linux, um comando retorna **0** quando dá certo (**true**) e um valor diferente de 0 quando falha (false).

As _condições_ são aplicadas entre colchetes `[ ]`. Após cada condição, deve-se adicionar `; then`. Além disso, ao final precisa-se adicionar o comando `fi`.

---

### Estrutura básica

Estrutura básica de `if`, `elif` e `else` e portável (sh e bash) segue este formato:

```bash
#!/bin/sh

if [ condição_1 ]; then
    # executa se condição_1 for verdadeira (status 0)
elif [ condição_2 ]; then
    # executa se condição_1 for falsa e condição_2 for verdadeira (status 0)
else
    # executa se nenhuma condição anterior for verdadeira
fi
```

Como funciona cada parte dessa estrutura:

- `if [ condição ]; then`: inicia o bloco condicional e testa a primeira condição. O `then` marca o início do que será executado se ela passar, ele não precisa estar necessariamente na mesma linha do `if`, podendo ficar na linha abaixo, similar ao `do` do `for`.
- `elif [ outra_condição ]; then`: opcional; só é testado se o `if` (e os elif anteriores) tiverem falhado. Você pode ter quantos `elif` precisar.
- `else`: opcional; funciona como o "caso contrário" padrão, rodando quando nada acima foi verdadeiro.
- `fi`: encerra o bloco condicional (é a palavra `if` escrita ao contrário).


Cuidados essenciais na sintaxe:

- **Espaços dentro de** `[ ... ]`: deixe espaço após `[` e antes de `]`, por exemplo, `[ "$uso" -ge 75 ]`. Colar"deixar junto" os colchetes na expressão gera erro de sintaxe.
- **Aspas nas variáveis**: sempre escrever `"$variavel"` dentro de `[ ... ]` para evitar falhas quando a variável estiver vazia ou tiver espaços.
- **Ordem dos `elif` em faixas numéricas**: teste do valor mais restritivo/alto para o mais amplo, senão um caso amplo pode capturar valores antes da hora.

---

### Exemplos

**Ex1**. Verifica se o arquivo /etc/resolv.conf existe:
```bash
#!/bin/sh

arquivo="/etc/resolv.conf"

if [ -f "$arquivo" ]; then
    echo "O arquivo $arquivo existe."
fi
```

Resultado:
```bash
O arquivo /etc/resolv.conf existe.
```

--

**Ex2**. Quando há exatamente duas opções excludentes, ou o host está Up ou Down:
```bash
#!/bin/sh

host="192.168.1.201"

if ping -c 1 -W 1 "$host" >/dev/null 2>&1; then
    echo "Host $host está acessível."
else
    echo "Host $host não respondeu ao ping."
fi
```

Resultado:
```bash
Host 192.168.1.201 está acessível
```

Obs: O `if` _também pode_ testar um comando direto `sem colchetes`: se o ping retornar 0, cai no `if`, senão, vai para o `else`.

--

**Ex3**. Muito útil para classificar valores numéricos usando operadores como `-ge` (maior ou igual) e `-gt` (maior que):
```bash
#!/bin/sh

uso=85

if [ "$uso" -ge 90 ]; then
    echo "Uso crítico ($uso%)."
elif [ "$uso" -ge 75 ]; then
    echo "Uso em atenção ($uso%)."
else
    echo "Uso normal ($uso%)."
fi
```

Resultado:
```bash
Uso em atenção (85%).
```


---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
