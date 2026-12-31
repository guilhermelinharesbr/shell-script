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

6. **Estrutura `case`**  
6.1. Leia uma cor `vermelho`, `verde`, `azul` e exiba uma mensagem correspondente para cada uma, com `*)` para `Cor desconhecida`.  
6.2. Leia `1`, `2` ou `3` e exiba `Iniciar`, `Pausar` ou `Parar`; qualquer outro valor deve exibir `Comando inválido`.

7. **Laço `for`**  
7.1. Percorra `seg` `ter` `qua` `qui` sex com `for` e imprima `Dia: <item>`.  
7.2. Percorra `10` `20` `30` `40` com `for` e imprima cada número em uma linha.  
7.3. Percorra `ping` `ssh` `curl` `git` com `for` e exiba `Ferramenta: <item>`.  
7.4. Percorra `a` `b` `c` com for e exiba `Letra: <item>`.  
7.5. Percorra `dev` `homolog` `prod` com `for` e imprima `Ambiente: <item>`.

8. **Laço `while`**  
8.1. Use `while` para imprimir os números de `1` a `3`, um por linha.  
8.2. Use `while` para fazer uma contagem regressiva de `5` até `1`.  
8.3. Use `while` para imprimir a palavra `Rodando` 4 vezes.  
8.4. Use `while` para somar os números de `1` a `5` em uma variável `soma` e exibir o resultado ao final.  
8.5. Use `while` para imprimir apenas números pares de `2` até `6` (`2`, `4`, `6`).

9. **Laço `until`**  
9.1. Use `until` pedindo para o usuário digitar `ok` até que ele digite exatamente ok, depois exiba `Tudo certo!`.

---

### Gabarito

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
        
6. **Estrutura `case`**  
6.1. [6.1.sh](lista_de_exercicios/estrutura_case/6.1.sh)  
6.2. [6.2.sh](lista_de_exercicios/estrutura_case/6.2.sh)  

7. **Laço `for`**  
7.1. [7.1.sh](lista_de_exercicios/laco_for/7.1.sh)  
7.2. [7.2.sh](lista_de_exercicios/laco_for/7.2.sh)  
7.3. [7.3.sh](lista_de_exercicios/laco_for/7.3.sh)  
7.4. [7.4.sh](lista_de_exercicios/laco_for/7.4.sh)  
7.5. [7.5.sh](lista_de_exercicios/laco_for/7.5.sh)

8. **Laço `while`**  
8.1. [8.1.sh](lista_de_exercicios/laco_while/8.1.sh)  
8.2. [8.2.sh](lista_de_exercicios/laco_while/8.2.sh)  
8.3. [8.3.sh](lista_de_exercicios/laco_while/8.3.sh)  
8.4. [8.4.sh](lista_de_exercicios/laco_while/8.4.sh)  
8.5. [8.5.sh](lista_de_exercicios/laco_while/8.5.sh)   

9. **Laço `until`**  
9.1. [9.1.sh](lista_de_exercicios/laco_until/9.1.sh)  

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
