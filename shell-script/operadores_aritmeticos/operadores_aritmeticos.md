# Operadores aritméticos

---

### Sumário 

- [Definição](#definição)
- [Exemplos](#exemplos)

---

### Definição

Em Shell Script os operadores aritméticos permitem realizar operações matemáticas.

Sendo eles:

| Operador | Descrição | Exemplos |
| :--- | :--- | :--- |
| `+` | Adição | `$(expr 15 + 15)` Resultado: 30 |
| `- ` | Subtração | `$(expr 130 - 15)` Resultado: 115 |
| `*` | Multiplicação | `$(expr 5 * 7)` Resultado: 35 |
| `/` | Divisão | `$(expr 32 / 2)` Resultado: 16 |
| `%` | Módulo | `$(expr 21 % 2)` Resultado: 1 |
| `=` | Igualdade | `[ $x = 8 ]` Verifica se a variável $x é igual a 8. Se fosse `x=8` estaria atribuindo o valor 8 à variável x, ao invés de fazer uma verificação de igualdade. |
| `!=` | Diferente | `[ $x != 3 ]` Verifica se variável x é diferente de 3. |

Obs: O `expr` não é uma palavra-chave interna do Shell como `if` ou `echo`, mas sim um programa utilitário externo do sistema operacional (geralmente localizado em `/usr/bin/expr`, fazendo parte do pacote GNU Coreutils no Linux). 
Ele existe desde os primórdios do Unix justamente porque o shell antigo `sh` não sabia fazer contas matemáticas sozinho, então ele precisava chamar o programa `expr` para avaliar a expressão e devolver o resultado na saída padrão.

---

### Exemplos

Ex1. Script com o operador lógico **+** e usando o **expr**, forma mais **antiga** de realizar operações aritméticas:
```bash
#!/bin/sh  

x=15
y=15
soma=$(expr $x + $y )

echo "A soma de $x + $y é igual a $soma"
```

Resultado: 
```bash
A soma de 15 + 15 é igual a 30
```

--

Ex2. Script com os operadores lógicos **+** e **-**, já com aforma mais **moderna** de realizar operações aritméticas:
```bash
#!/bin/sh

x=25
y=30
soma=$((x + y))
subtracao=$((x - y))

echo "A soma de $x + $y é igual a $soma"
echo "A subtração de $x - $y é igual a $subtracao"
```

Resultado: 
```bash
A soma de 25 + 30 é igual a 55
A subtração de 25 - 30 é igual a -5
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
