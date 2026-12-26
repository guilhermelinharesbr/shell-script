# CASE

---

### Sumário 

- [Definição](#definição)
- [Estrutura básica](#estrutura-básica)
- [Exemplos](#exemplos)

---

### Definição

O **case** em Shell Script é uma estrutura condicional usada para comparar uma única variável ou valor contra vários padrões possíveis. Ele funciona de forma muito parecida com o _switch_ de outras linguagens de programação.

Quando tem-se muitos **elif** testando a mesma variável (por exemplo, opções de um menu ou argumentos de linha de comando), o _case_ deixa o código muito mais limpo, legível e fácil de manter.

---

### Estrutura básica

A sintaxe padrão (compatível com POSIX, funciona tanto em sh quanto em bash) é esta:

```bash
#!/bin/sh

case "$variavel" in
    padrao1)
        # comandos se "$variavel" combinar com padrao1
        ;;
    padrao2)
        # comandos se "$variavel" combinar com padrao2
        ;;
    *)
        # comandos se nenhum padrão anterior combinar (equivale ao else)
        ;;
esac
```

Como funciona cada parte dessa estrutura:

- `case "$variavel" in`: inicia a estrutura e informa qual valor será avaliado. Sempre use aspas duplas em `"$variavel"`.
- `padrao)`: define o texto ou padrão que você quer testar, sempre fechado por um parêntese `)`.
- `;;`: encerra aquele bloco de comandos (funciona como o `break` do `switch` em outras linguagens, sem ele, dá erro de sintaxe).
- `*)`: é o curinga padrão (default). Ele captura qualquer valor que não tenha batido com nenhum padrão acima.
- `esac`: fecha o `case` (é a palavra `case` escrita ao contrário, assim como `fi` fecha `if`).

Cuidados essenciais na sintaxe:

- **Não esqueça o `;;`**: cada bloco precisa terminar com dois pontos e vírgula (`;;`).
- **O `*)` deve ficar por último**: como o shell testa os padrões de cima para baixo e para no primeiro que combinar, se você colocar `*)` no começo, os padrões de baixo nunca serão executados.
- **Diferencia maiúsculas e minúsculas**: `sim` é diferente de `SIM`, por isso é comum listar ambos com `|` (ex.: `s|S`).
- **Fechamento obrigatório com `esac`**: assim como `if/fi` e `do/done`, todo `case` precisa ser fechado com `esac`.

---

### Exemplos

**Ex1**. Menu simples com opções:
```bash
#!/bin/sh

printf "Escolha uma opção (1-3): [1]Ver data, [2]Ver usuário, [3]Sair: "
read -r opcao

case "$opcao" in
    1)
        echo "Você escolheu: Ver data"
        date
        ;;
    2)
        echo "Você escolheu: Ver usuário"
        whoami
        ;;
    3)
        echo "Saindo..."
        ;;
    *)
        echo "Opção inválida: $opcao"
        ;;
esac
```

--

**Ex2**. Testar vários padrões na mesma linha com `|` (`ou / or`). Pode-se usar a barra vertical `|` para dizer que mais de uma resposta deve executar o mesmo bloco:
```bash
#!/bin/sh

printf "Deseja continuar? (s/n): "
read -r resposta

case "$resposta" in
    s|S|sim|SIM)
        echo "Continuando..."
        ;;
    n|N|nao|NAO)
        echo "Operação cancelada."
        ;;
    *)
        echo "Resposta não reconhecida."
        ;;
esac
```

--

**Ex3**. O `case` não compara apenas texto exato, ele aceita padrões de _globbing_, como `*` (qualquer sequência de caracteres):
```bash
#!/bin/sh

arquivo="backup.tar.gz"

case "$arquivo" in
    *.txt)
        echo "É um arquivo de texto."
        ;;
    *.tar.gz|*.tgz)
        echo "É um arquivo compactado."
        ;;
    *)
        echo "Outro tipo de arquivo."
        ;;
esac
```

Resultado:
```bash
É um arquivo compactado.
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
