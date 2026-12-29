# Exercícios

---

### Sumário:

- [Descrição](#descrição)
- [Lista de exercícios](#lista-de-exercícios)
- [Gabarito](#gabarito)

---

### Descrição

Nesta parte do repositório terão exercícios com seus respectivos gabaritos, o intuito é praticar o que foi estudado.

---

### Lista de exercícios

1. **Olá, mundo personalizado**
Crie um script que guarde o seu nome em uma variável e exiba na tela a mensagem: `Olá, <nome>! Bem-vindo ao Shell Script`.
2. **Entrada do usuário**
Peça para o usuário digitar a cidade onde mora `read -r` e imprima: `Você mora em: <cidade>`.
3. **Soma de dois números inteiros**
Crie duas variáveis (`a=7` e `b=5`), calcule a soma usando `$((...))` e exiba o resultado no formato: `A soma de 7 + 5 é 12`.
4. **Maior ou menor de idade** (`if/else`)
Peça a idade do usuário. Se for maior ou igual a `18` `-ge`, exiba `Maior de idade`. Caso contrário, exiba `Menor de idade`.
5. **Classificação de nota** (`if`/`elif`/`else`)
Peça uma nota inteira de `0` a `10`.
Se for `7` ou mais: `Aprovado`
Se for `5` ou `6`: `Recuperação`
Caso contrário: `Reprovado`

--

1. **Variáveis e saída de texto**  
1.1. Crie uma variável `sistema="Linux"` e exiba: `Sistema operacional: Linux`.  
1.2. Armazene o nome de um serviço em `servico="ssh"` e imprima: `Verificando o serviço ssh....`  
1.3. Crie duas variáveis `usuario="admin"` e `porta="22"` e exiba: `Conectando como admin na porta 22`.  
1.4. Guarde uma mensagem de status em `status="OK"` e imprima: `Status atual: [OK]`.  
1.5. Crie uma variável `diretorio="/var/log"` e mostre na tela: `Diretório base: /var/log`.

2. **Entrada do usuário (`read -r`)**  
2.1. Peça o nome do usuário com `read -r` e exiba: `Usuário informado: <nome>`.  
2.2. Solicite o nome de um host e imprima: `Alvo configurado: <host>`.  
2.3. Peça a porta de rede desejada e exiba: `Porta escolhida: <porta>`.  
2.4. Pergunte o nome de um pacote e mostre: `Instalando pacote: <pacote>`.  
2.5. Peça uma confirmação (`s` ou `n`) e exiba: `Você digitou: <resposta>`.

3. **Aritmética com inteiros (`$((...))`)**  
3.1. Defina `x=12` e `y=8`, calcule a soma com `$((...))` e exiba: `12 + 8 = 20`.  
3.2. Defina `total=100` e `usado=35`, calcule quanto sobrou com `$((...))` e exiba: `Livre: 65`.  
3.3. Crie `preco=15` e `qtd=4`, calcule o valor total com `$((...))` e imprima: `Total: 60`.  
3.4. Crie `base=20` e `desconto=5`, calcule o valor final com `$((...))` e mostre: `Valor final: 15`.  
3.5. Defina `n=10`, some 1 usando `n=$((n + 1))` e exiba: `Novo valor: 11`.

4. **Condicional `if / else`**  
4.1. Leia um número inteiro e exiba `Maior que 10` se for maior que 10 (`-gt`), ou `10 ou menor` caso contrário.  
4.2. Leia uma senha. Se for igual a `1234`, exiba `Senha correta`; senão, exiba `Senha incorreta`.  
4.3. Leia um número e exiba `Par` se o resto da divisão por 2 `$((num % 2))` for 0 `-eq`, ou `Ímpar` caso contrário.  
4.4. Leia um valor e exiba `Zero` se for igual a `0` `-eq`, ou `Diferente de zero` caso contrário.  
4.5. Leia uma resposta (`sim` ou `nao`). Se for sim, exiba `Prosseguindo...`; senão, exiba `Cancelado`.

5. **Condicional `if / elif / else`**  
5.1. Leia uma temperatura inteira: `>= 30` -> `Quente`, `>= 18` -> `Agradável`, senão `Frio`.  
5.2. Leia a velocidade em km/h: `> 80` -> `Acima do limite`, `>= 60` -> `Atenção`, senão `Dentro do limite`.  
5.3. Leia um saldo inteiro: `> 0` -> `Saldo positivo`, `= 0` -> `Saldo zerado`, senão `Saldo negativo`.  
5.4. Leia a porcentagem de bateria: `>= 80` -> `Carga alta`, `>= 20` -> `Carga média`, senão `Bateria fraca`.


---

### Gabarito

1. [01.sh](lista_de_exercicios/01.sh)  
2. [02.sh](lista_de_exercicios/02.sh)  
3. [03.sh](lista_de_exercicios/03.sh)  
4. [04.sh](lista_de_exercicios/04.sh)  
5. [05.sh](lista_de_exercicios/05.sh)

--

1. **Variáveis e saída de texto**  
1.1. [1.1.sh](lista_de_exercicios/variaveis_e_saida_de_texto/1.1.sh)  
1.2. [1.2.sh](lista_de_exercicios/variaveis_e_saida_de_texto/1.2.sh)  
1.3. [1.3.sh](lista_de_exercicios/variaveis_e_saida_de_texto/1.3.sh)  
1.4. [1.4.sh](lista_de_exercicios/variaveis_e_saida_de_texto/1.4.sh)  
1.5. [1.5.sh](lista_de_exercicios/variaveis_e_saida_de_texto/1.5.sh)  

2. **Entrada do usuário (`read -r`)**  
2.1. [2.1.sh](lista_de_exercicios/entrada_do_usuario/2.1.sh)  
2.2. [2.2.sh](lista_de_exercicios/entrada_do_usuario/2.2.sh)  
2.3. [2.3.sh](lista_de_exercicios/entrada_do_usuario/2.3.sh)  
2.4. [2.4.sh](lista_de_exercicios/entrada_do_usuario/2.4.sh)  
2.5. [2.5.sh](lista_de_exercicios/entrada_do_usuario/2.5.sh)

3. **Aritmética com inteiros (`$((...))`)**  
3.1. [3.1.sh](lista_de_exercicios/aritmetica_com_inteiros/3.1.sh)  
3.2. [3.2.sh](lista_de_exercicios/aritmetica_com_inteiros/3.2.sh)  
3.3. [3.3.sh](lista_de_exercicios/aritmetica_com_inteiros/3.3.sh)  
3.4. [3.4.sh](lista_de_exercicios/aritmetica_com_inteiros/3.4.sh)  
3.5. [3.5.sh](lista_de_exercicios/aritmetica_com_inteiros/3.5.sh)


4. **Condicional `if / else`**  
4.1. [4.1.sh](lista_de_exercicios/condicional_if_else/4.1.sh)  
4.2. [4.2.sh](lista_de_exercicios/condicional_if_else/4.2.sh)  
4.3. [4.3.sh](lista_de_exercicios/condicional_if_else/4.3.sh)  
4.4. [4.4.sh](lista_de_exercicios/condicional_if_else/4.4.sh)  
4.5. [4.5.sh](lista_de_exercicios/condicional_if_else/4.5.sh)


5. **Condicional `if / elif / else`**  
5.1. [5.1.sh](lista_de_exercicios/condicional_if_elif_else/5.1.sh)  
5.2. [5.2.sh](lista_de_exercicios/condicional_if_elif_else/5.2.sh)  
5.3. [5.3.sh](lista_de_exercicios/condicional_if_elif_else/5.3.sh)  
5.4. [5.4.sh](lista_de_exercicios/condicional_if_elif_else/5.4.sh)  
5.5. [5.5.sh](lista_de_exercicios/condicional_if_elif_else/5.5.sh)         

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
