# Operadores relacionais

---

### Sumário 

- [Definição](#definição)
- [Exemplos](#exemplos)

---

### Definição

Em Shell Script para comparar valores, precisa-se utilizar os operadores relacionais.


Sendo eles:

| Operador | Definição |
| :--- | :--- |
| `-eq` | Igual / _Equal_ |
| `-ne` | Diferente / _Not equal_ |
| `-gt` | Maior que / _Greater than_ |
| `-lt` | Menor que / _Less than_ |
| `-ge` | Maior ou igual que / _Greater than or equal_ |
| `-le` | Menor ou igual que / _Less than or equal_ |




---

### Exemplos

Ex1. Script com o operador relacional **-gt**:
```bash
#!/bin/sh  

x=15
y=30

# Verifica se x é maior que y
if [ $x -gt $y ]; then
    echo 'x maior que y'
fi

# Verifica se y é maior que x
if [ $y -gt $x ]; then
    echo 'y maior que x'
fi
```

Resultado: 
```bash
y maior que x
```

--

Ex2. Otimizando o script do exemplo 1, usando uma única estrutura condicional:
```bash
#!/bin/sh  

x=15
y=30

# Verifica se x é maior que y
if [ $x -gt $y ]; then
    echo 'x maior que y'
elif [ $y -gt $x ]; then
    echo 'y maior que x'
fi
```

Resultado: 
```bash
y maior que x
```

--

Ex3. Otimizando o script do exemplos 1 e 2, agora colocando uma condição final `else`, caso nenhuma outra condição seja verdadeira:
```bash
#!/bin/sh  

x=15
y=15

# Verifica se x é maior que y
if [ $x -gt $y ]; then
    echo 'x maior que y'
elif [ $y -gt $x ]; then
    echo 'y maior que x'
else
    echo "x é igual a y"
fi
```

Resultado: 
```bash
x é igual a y
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
