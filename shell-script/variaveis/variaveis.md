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

Pode-se escrever as variáveis toda com todas as letras maiúsculas ou com todas as letras minúsculas.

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
