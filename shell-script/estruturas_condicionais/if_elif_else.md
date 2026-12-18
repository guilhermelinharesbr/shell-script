# IF, ELIF e ELSE

---

### Sumário 

- [Definição](#definição)
- [Exemplos](#exemplos)

---

### Definição

Em Shell Script (especialmente no _bash_, padrão na maioria das distribuições Linux), as estruturas **if**, **elif** e **else** servem para tomar decisões com base no código de saída (exit status) de um comando ou no resultado de uma condição.

Uma particularidade importante do Shell em relação a linguagens como Python ou C é que o if avalia comandos, e não apenas expressões booleanas. No Linux, um comando retorna **0** quando dá certo (**true**) e um valor diferente de 0 quando falha (false).

As _condições_ são aplicadas entre colchetes `[ ]`. Após cada condição, deve-se adicionar `; then`. Além disso, ao final precisa-se adicionar o comando `fi`.


---

### Exemplos

Ex1. Mostrando as estruturas condicionias if, elif e else de maneira simplificada:
```bash
#!/bin/bash

if [ condicao ]; then
    echo '...'
elif [ outra_condicao ]; then
    echo '...'
else
    echo '...'
fi
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
