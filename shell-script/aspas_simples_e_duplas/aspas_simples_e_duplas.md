# Aspas Simples e Duplas

---

### Sumário 

- [Descrição](#descrição)
- [Aspas Simples](#aspas-simples)
- [Aspas Duplas](#aspas-duplas)
- [Tabela Comparativa](#tabela-comparativa)

---

### Descrição

A diferença central entre **aspas duplas** `"..."` e **aspas simples** `'...'` em Shell Script está no fato de que as **aspas duplas permitem expansões** (como ler variáveis e executar comandos), enquanto as **aspas simples preservam o texto de forma literal**, sem expandir nada.

Ambas protegem espaços em branco e caracteres especiais de **globbing** (como `*` e `?`) para que não sejam divididos ou expandidos como nomes de arquivos de forma indesejada, mas reagem de formas opostas a `$` e `\`.

---

### Aspas Simples

Dentro de aspas simples, quase tudo é tratado como texto puro:

- Variáveis como `'$nome'` não são expandidas, o shell imprime literalmente `$nome`.
- Substituição de comando como `'$(date)'` não roda, fica literalmente `$(date)`.
- Barra invertida `\` também é literal, não existe caractere de escape dentro de `'...'`.
- A única coisa que não entra dentro de aspas simples é outra aspa simples `'`, porque ela fecha o trecho literal.

**Ex**. Mostrando o comportamento das aspas simples com variáveis:

```bash
#!/bin/sh

nome="Guilherme"

echo 'Olá, $nome! Hoje é $(date).'
```

Resultado:
```bash
Olá, $nome! Hoje é $(date).
```

---

### Aspas Duplas

Dentro de aspas duplas, o shell **mantém espaços e impede word splitting e globbing**, mas **continua interpretando**:

- Variáveis `$var` ou `${var}`
- Substituição de comando `$(comando)`
- Alguns caracteres com barra invertida `\"`, `\\`, `\$`

**Ex**. Mostrando o comportamento das aspas duplas com variáveis:

```bash
#!/bin/sh

nome="Guilherme"

echo "Olá, $nome! Hoje é $(date)."
```

Resultado:
```bash
Olá, Guilherme! Hoje é Tue Dec 22 05:08:07 PM UTC 2026.
```

--

**Ex2**. Comparando o compartamento das aspas duplas com as aspas simples em relação à `\`:

```bash
#!/bin/sh

host="srv-app-01"
caminho='C:\Users\Guilherme\notas.txt'

echo 'Aspas simples com variável e barra: $host -> \n \t \'
echo "Aspas duplas com variável e barra: $host -> \n \t \\"
echo "Caminho literal salvo na variável: $caminho"
```

Resultado:
```bash
Aspas simples com variável e barra: $host -> \n \t \
Aspas duplas com variável e barra: srv-app-01 -> \n \t \
Caminho literal salvo na variável: C:\Users\Guilherme\notas.txt
```

---

### Tabela Comparativa

| Comportamento | Aspas simples (`'...'`) | Aspas duplas (`"..."`) |
| :--- | :--- | :--- |
| **Expande variáveis (`$var`)?** | Não (fica literal `$var`) | Sim (substitui pelo valor) |
| **Executa `$(comando)`?** | Não (fica literal `$(comando)`) | Sim (executa e insere a saída) |
| **Preserva espaços e quebras de linha?** | Sim | Sim |
| **Evita expansão de `*` e `?`?** | Sim | Sim |
| **Interpreta `\` como escape?** | Não (tudo literal) | Sim (em casos específicos como `\"`, `\\`, `\$`) |

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
