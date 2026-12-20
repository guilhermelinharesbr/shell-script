# Variáveis em Shell Script

---

### Sumário 

- [Definição](#definição)
- [Exemplos](#exemplos)

---

### Definição

Para criar uma variável apenas inserindo um nome e atribuindo um valor com o operador `=`. 

Não pode ter espaços entre o nome da variável, o operador `=` e o valor atribuído.

Para **chamar** as variáveis, é preciso colocar um cifrão `$` antes de seu nome. Entretanto, esse cifrão _não é necessário_ na hora de **declará-la**.

Preferencialmente usa-se as as variáveis nos scripts entre aspas duplas, como `"$NOME"`.

**Não pode ter espaço em branco na atribuição**, não pode haver espaço antes nem depois do `=` (`NOME="valor"` funciona; `NOME = "valor"` tenta rodar o comando `NOME` com os argumentos `=` e `"valor"`). Já o valor da variável pode ter espaços se estiver entre aspas (`NOME="meu valor"`).

**Não pode usar traço** `-`, nomes válidos de variáveis em shell (sh/bash) usam apenas letras `A-Z, a-z`, dígitos `0-9` e sublinhado `_`, e não podem começar com número. Um hífen `-` no nome não é permitido em atribuições padrão (e costuma gerar erro de identificador inválido).

É **case sensitive** (diferencia maiúsculas e minúsculas): `HOST, host e Host` são três variáveis completamente distintas.

**Evitar usar palavras reservadas** (e variáveis especiais/de ambiente importantes): palavras como `if, then, else, elif, fi, for, while, until, do, done, case, esac, in, function` são palavras reservadas da sintaxe do shell e causam erro ou conflito. Também vale evitar sobrescrever variáveis importantes do ambiente como `PATH, HOME, USER, IFS ou SHELL`, a menos que seja intencional.

---

### Exemplos

Ex. Shell Script com uma declaração da variável **mensagem** e depois chamando ela usando o **$mensagem**:
```bash
#!/bin/sh

mensagem="Olá mundo!"

echo "A mensagem é: $mensagem"
```

Execução:
```bash
chmod +x exemplo_variaveis.sh
./exemplo_variaveis.sh
```

Resultado: 
`A mensagem é: Olá mundo!`


Ex2. Tipos de variáveis que são aceitas:
- `mensagem`
- `MENSAGEM`
- `mensagem_importante`
- `MENSAGEM_IMPORTANTE`

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
