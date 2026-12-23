# Indentação em Shell Script

---

### Sumário 

- [Descrição](#descrição)
- [Exemplos](#exemplos)

---

### Descrição

A **indentação não é obrigatória** e não afeta a lógica do código, ao contrário de lingaugens como Python, onde os espaços definem os blocos.

No Shell Script, quem abre e fecha os blocos são palavras-chave explícitas (`if`...`fi`, `do`...`done`, `case`...`esac`). Por isso, um código sem indentação nenhuma funciona normalmente.

Mesmo assim, para quem escreve e lê o script, a **indentação é essencial como boa prática**, ela deixa o fluxo claro e ajuda a encontrar erros de fechamento (`done` ou `fi` faltando) muito mais rápido.

---

### Exemplos

Os dois exemplos abaixo executam exatamente a mesma coisa no terminal:

**Ex1**. Sem indentaçãofunciona, mas é difícil de ler:
```bash
#!/bin/sh
nome="Ana"
if [ "$nome" = "Ana" ]; then
echo "Olá, Ana!"
else
echo "Você não é a Ana."
fi
```

Resultado:
```bash
Olá, Ana!
``` 

--

**Ex2**. Com indentação fica óbvio o que está dentro do `if` e do `else`:
```bash
#!/bin/sh

nome="Ana"

if [ "$nome" = "Ana" ]; then
    echo "Olá, Ana!"
else
    echo "Você não é a Ana."
fi
```

Resultado:
```bash
Olá, Ana!
``` 

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
