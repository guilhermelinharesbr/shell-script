# Tipos de dados em Shell Script

---

### Sumário 

- [Definição](#definição)
- [Exemplos](#exemplos)

---

### Definição

Em Shell Script _tudo é tratado por padrão como_ **`string`** (cadeia de caracteres), mas o shell oferece mecanismos específicos para interpretar valores como _números inteiros_ ou avaliar condições _booleanas_ quando precisa-se disso.

Diferente de linguagens com tipagem forte ou estática (como Python, Java ou C), variáveis no shell **não têm** um tipo fixo como `int, float ou bool` na declaração. Quando você escreve `n=10`, o shell guarda `"10"` como texto, e só passa a tratar aquilo como número quando usa-se um contexto aritmético ou um operador numérico.

--

Dentro de testes `[ ... ]`, precisa-se escolher o operador certo conforme a intenção:

- Comparação numérica (inteiro): `-eq`, `-ne`, `-gt`, `-lt`, `-ge`, `-le`, por exemplo `[ "$a" -lt "$b" ]`
- Comparação de texto (string): `=`, `!=`, por exemplo `[ "$a" = "10" ]`

Obs: O shell padrão `sh / bash` trabalha com números inteiros na aritmética interna `$(( ... ))`. Para números decimais (ponto flutuante), o shell costuma delegar o cálculo a ferramentas externas como `awk` ou `bc`.

--

Valores booleanos `true` / `false`:

O Shell Script também não tem um tipo booleano nativo como **True** e **False** em outras linguagens. Em vez disso, ele usa códigos de saída (**exit status**):

- `0` significa _sucesso_ / verdadeiro (`true`).
- Qualquer valor `diferente de 0` (como `1`, `2`, etc.) significa falha / falso (`false`).

Comandos como `true` (sempre retorna 0) e `false` (sempre retorna 1) existem justamente para produzir esses códigos de saída.

---

### Exemplos

**Ex1**. Ao tentar somar duas "variáveis numéricas" diretamente como texto, não funciona como soma matemática:
```bash
#!/bin/sh

a="10"
b="20"

echo "$a$b"
```

Resultado:
`1020` 

Obs: Foi feita a concatenação de strings, não a soma. 

--

**Ex2**. Para fazer conta de verdade, usa-se expansão aritmética `$(( ... ))` (padrão POSIX, funciona em `sh` e `bash`):
```bash
#!/bin/sh

a="10"
b="20"

soma=$((a + b))
echo "$soma"
```

Resultado:
`30` 

--




---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
