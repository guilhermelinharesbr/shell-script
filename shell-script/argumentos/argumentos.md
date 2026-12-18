# Argumentos em Shell Script

---

### Sumário 

- [Definição](#definição)
- [Exemplos](#exemplos)

---

### Definição

Em shell script, **argumentos** (ou **parâmetros posicionais**) são os valores passados para o script na linha de comando no momento em que ele é executado, permitindo alterar o comportamento dele sem precisar editar o código.

Eles são acessados por posição usando variáveis especiais: `$1` é o primeiro argumento, `$2` o segundo, e assim por diante, enquanto `$0` é o nome do próprio script e `$#` é a quantidade total de argumentos recebidos.

---

### Exemplos

Ex. Shell Script com três declarações de variáveis, que serão usadas na execução do comando, serão digitados como **argumentos** os nomes de três cidades para que sejam exibidas no resultado:
```bash
#!/bin/sh  

echo "Parâmetros digitados: $1 $2 $3"
echo "Total de parâmetros/argumentos digitados: $#"
echo "Script executado: $0"
```

Execução:
```bash
chmod +x exemplo_argumentos.sh
./exemplo_argumentos.sh Fortaleza Recife Salvador
```

Resultado: 
```bash
Parâmetros digitados: Fortaleza Recife Salvador
Parâmetros digitados: 3
Script executado: ./exemplo_argumentos.sh
```

--

Segunda execução:
```bash
./exemplo_argumentos.sh Fortaleza Recife
```

Resultado: 
```bash
Parâmetros digitados: Fortaleza Recife
Parâmetros digitados: 2
Script executado: ./exemplo_argumentos.sh
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
