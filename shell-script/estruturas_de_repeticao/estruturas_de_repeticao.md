# Estruturas de repetição

---

### Sumário 

- [Definição](#definição)

---

### Definição

As **estruturas de repetição** (ou laços / loops) em Shell Script são construções que permitem executar um mesmo bloco de comandos várias vezes de forma automatizada, evitando duplicar código e facilitando tarefas repetitivas como percorrer arquivos, testar hosts, ler linhas de um log ou aguardar um serviço subir.

Em vez de escrever o mesmo comando repetidas vezes, o shell avalia uma lista de itens ou uma condição (baseada no código de saída / _exit status_ dos comandos) e repete o bloco entre `do` e `done` enquanto houver itens ou enquanto a condição for satisfeita.

Principais estruturas de repetição no Shell:

- [for](for.md): percorre uma lista conhecida de valores (palavras, arquivos, argumentos ou sequências/contadores numéricos) e executa o bloco uma vez para cada elemento.
- [while](while.md): repete o bloco enquanto uma condição ou comando retornar verdadeiro (_exit status 0_). Ideal quando o número exato de repetições não é fixo de antemão.
[until](): faz o oposto do while, repete o bloco enquanto a condição for falsa (_status diferente de 0_) e para assim que ela se tornar verdadeira.

Além das estruturas em si, existem dois comandos de controle usados dentro desses laços:

- **break**: interrompe e sai do laço imediatamente.
- **continue**: encerra a iteração atual e passa direto para a próxima repetição.

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
