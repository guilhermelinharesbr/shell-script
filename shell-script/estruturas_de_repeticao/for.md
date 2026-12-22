# FOR

---

### Sumário 

- [Definição](#definição)
- [Estrutura básica](#estrutura-básica)
- [Exemplos](#exemplos)

---

### Definição

Em Shell Script, o laço `for` em Shell Script é uma estrutura de repetição usada para executar um mesmo bloco de comandos _uma vez para cada item de uma lista_ (como palavras, arquivos, endereços IP, números ou argumentos passados ao script).

Em vez de repetir vários comandos manualmente, você define uma variável de controle que recebe um valor por vez e roda o bloco de código dentro de `do ... done`.


---

### Estrutura básica

A forma mais clássica e fundamental é percorrer uma lista de itens após `in`:

```bash
#!/bin/sh

for variavel in item1 item2 item3; do
    # comandos executados para cada item
    echo "Item atual: $variavel"
done
```

Como funciona cada parte dessa estrutura:

- `for variavel in`: cria a variável (sem `$` na declaração) e define a sequência de valores que ela vai assumir.
- `do`: marca o início do bloco de comandos que será repetido.
- `$variavel`: acessa o valor da iteração atual (use aspas como `"$variavel"` ao passar para comandos ou testes).
- `done`: encerra o bloco de repetição do for.

Obs: o `do` pode ficar na linha de baixo sem `;`, ou na mesma linha após `;`, mas preferencialmente usa-se na mesma linha.

--

Controle dentro do laço: `break` e `continue`:

`break`: interrompe o for imediatamente e continua o script após o done.
`continue`: pula o restante dos comandos da volta atual e vai direto para o próximo item da lista.

--

Cuidados essenciais na sintaxe:

- **Espaços dentro de** `[ ... ]`: deixe espaço após `[` e antes de `]`, por exemplo, `[ "$uso" -ge 75 ]`. Colar"deixar junto" os colchetes na expressão gera erro de sintaxe.
- **Aspas nas variáveis**: sempre escrever `"$variavel"` dentro de `[ ... ]` para evitar falhas quando a variável estiver vazia ou tiver espaços.
- **Fechamento obrigatório** com `done`: todo laço aberto com `do` exige seu respectivo done no final do bloco.
- **Sem `$` no nome da variável após `for`**: escreve-se `for item in a b c`, e não `for $item in a b c`. O `$` só entra depois, ao ler o valor (`"$item"`).
- **Portabilidade (`sh` vs. `bash`)**: expansões como `{1..10}` ou laços numéricos `(( i = 0; i < 5; i++ ))` são recursos do `bash` (e de alguns shells estendidos), não do `/bin/sh` POSIX puro (como o `ash` do Alpine). Se usar `#!/bin/sh`, prefira listas explícitas, comandos como `seq` ou contadores com `while/until`.
- **Expansão de palavras (word splitting) em variáveis sem aspas**: se fizer `for arq in $lista_arquivos`, nomes com espaços serão quebrados em pedaços. Para ler linhas com segurança, o `while IFS= read -r` costuma ser mais previsível.
- **Globbing (`*.conf`) quando não há correspondência**: se nenhum arquivo bater com o padrão, o comportamento pode variar conforme o shell; sempre vale validar com `[ -e "$arq" ]` ou `[ -f "$arq" ]` se for operar sobre o arquivo.

---

### Exemplos

**Ex1**. Exibe três saídas do comando echo, mudando apenas a variável:

```bash
#!/bin/sh

for ambiente in dev homolog prod; do
    echo "Preparando ambiente: $ambiente"
done
```

Resultado:
```bash
Preparando ambiente: dev
Preparando ambiente: homolog
Preparando ambiente: prod
```

--

**Ex2**. Lista todos os arquivos que terminam .conf no diretório /etc:

```bash
#!/bin/sh

for arquivo in /etc/*.conf; do
    echo "Arquivo encontrado: $arquivo"
done
```

Resultado:
```bash
Arquivo encontrado: /etc/adduser.conf
Arquivo encontrado: /etc/ca-certificates.conf
Arquivo encontrado: /etc/debconf.conf
...
Arquivo encontrado: /etc/usb_modeswitch.conf
Arquivo encontrado: /etc/vconsole.conf
Arquivo encontrado: /etc/xattr.conf
```

--

**Ex3**. Utilizando o `continue`, neste script é percorrida uma lista de serviços e pula apenas o serviço bacula-fd (porque está em manutenção), mas continua testando todos os outros serviços da lista:

```bash
#!/bin/sh

for servico in sshd crond bacula-fd rsyslog; do
    if [ "$servico" = "bacula-fd" ]; then
        echo "Pulando $servico (em manutenção)..."
        continue
    fi

    echo "Verificando serviço: $servico"
done

echo "Verificação de serviços concluída."
```

Resultado:
```bash
Verificando serviço: sshd
Verificando serviço: crond
Pulando bacula-fd (em manutenção)...
Verificando serviço: rsyslog
Verificação de serviços concluída.
```

Obs: O que acontece: quando `$servico` vale `bacula-fd`, o continue ignora o `echo "Verificando serviço..."` dessa volta e vai direto para `rsyslog`.

--

**Ex4**. Utilizando o `break`, neste script é procurado um host ativo na rede: assim que encontra o primeiro que responde ao ping, usa o `break` para sair do laço imediatamente e não testar os restantes:

```bash
#!/bin/sh

for host in 192.168.1.10 192.168.1.20 192.168.1.50 192.168.1.200; do
    echo "Testando $host..."

    if ping -c 1 -W 1 "$host" >/dev/null 2>&1; then
        echo "Host ativo encontrado: $host. Parando a busca."
        break
    fi
done

echo "Busca finalizada."
```

Resultado:
```bash
Testando 192.168.1.10...
Testando 192.168.1.20...
Host ativo encontrado: 192.168.1.20. Parando a busca.
Busca finalizada.
```

Obs: O que acontece: se 192.168.1.20 responder, o `break` interrompe o `for` na mesma hora, 192.168.1.50 e 192.168.1.200 nem chegam a ser testados, e o script segue direto para `"Busca finalizada."`.

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
