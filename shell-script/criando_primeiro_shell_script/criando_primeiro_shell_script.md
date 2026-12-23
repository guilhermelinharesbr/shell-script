# Criando o primeiro Shell Script

---

### Sumário 

- [Descrição](#descrição)
- [Prática](#prática)

---

### Descrição

Neste artigo serão apresentados conceitos básicos para a criação de um script.

Os scripts devem ser salvos com a extensão `.sh`.

Para que um script seja executado ele precisa ter a permissão de execução ativada.

É uma boa prática **deixar uma linha em branco** no **final do script**, pois evita colar ou concatenar arquivos, evita que a última instrução do script seja ignorada por alguma ferramenta, etc. Evitar deixar várias linhas em branco no final, e sim apenas uma.

---

### Prática

Criando o arquivo de script:
```bash
vim ola_mundo.sh
```

Conteúdo do script:
```bash
#!/bin/bash

echo "Olá Mundo!"
```

Fornecendo permissão de execução para o script:
```bash
chmod +x ola_mundo.sh
```

Execução:
```bash
./ola_mundo.sh
```

Resultado:
```bash
Olá Mundo!
```

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
