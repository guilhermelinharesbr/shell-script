# Operadores lógicos

---

### Sumário 

- [Definição](#definição)
- [Exemplos](#exemplos)

---

### Definição

Em Shell Script os operadores lógicos permitem realizar múltiplas comparações:

Sendo eles:

| Operador | Descrição | Exemplos |
| :--- | :--- | :--- |
| `!` | Diferente | `[ ! $x = 5 ]` Verifica se o valor de x é diferente de 5. |
| `-o ` | ou / _or_ | `[ $x = 5 -o $x = 15 ]` Verifica se o valor de x é igual a 5 ou 15 |
| `-a` | e / _and_ | `[ $x -gt 1 -a $x -lt 8 ]` Verifica se o valor de x é maior que 1 e menor que 8. |


---

### Exemplos

Ex1. Script com o operador lógico **-a**:
```bash
#!/bin/sh  

x=18

if [ $x -gt 1 -a $x -lt 20 ]; then
	echo 'x é maior que 1 e menor que 20'
fi
```

Resultado: 
```bash
x é maior que 1 e menor que 20
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
