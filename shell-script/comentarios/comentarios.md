# Comentários

---

### Sumário 

- [Definição](#definição)
- [Exemplos](#exemplos)

---

### Definição

Em shell script, os comentários começam com o caractere `#` e vão até o final da linha. Tudo o que vier depois de `#` naquela linha é ignorado pelo shell durante a execução.

Detalhes importantes:
- **Não existe comentário de bloco nativo** `/* ... */` no bash ou no sh padrão: para comentar várias linhas, você coloca `#` no início de cada linha ou usa um bloco `<<'EOF'` como `: <<'EOF' ... EOF`, embora comentar linha a linha com `#` seja o mais claro e padrão.
- **Exceção da linha 1**: o `#!` na primeira linha do arquivo não é um comentário comum, mas sim a shebang (que define o interpretador do script).
- **Cuidado com aspas**: um `#` dentro de aspas simples `'#'` ou aspas duplas `"#"` vira texto literal, não um comentário, por exemplo, `echo "# não é comentário"` imprime `# não é comentário`.

---

### Exemplos

No script abaixo foi adicionada uma linha comentada:
```bash
#!/bin/bash

# Esta linha está comentada e não aparecerá quando o script for executado.
echo "Olá Mundo!"
```

Execução:
```bash
./exemplo_comentario.sh
```

Resultado: 
```bash
Olá Mundo!
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
