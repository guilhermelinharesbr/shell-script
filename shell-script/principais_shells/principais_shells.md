# Principais Shells

---

### Sumário 

- [Descirção](#descrição)
- [sh](#sh)
- [bash](#bash)
- [zsh](#zsh)
- [ash / dash](#ash--dash)
- [fish](#fish)
- [Tabela de comparação dos Shells](#tabela-de-comparação-dos-shells)

---

### Descrição

No Linux e no Unix, um shell é o interpretador de linha de comando que lê seus comandos, executa programas e permite criar scripts de automação. Embora muita gente use o termo "shell script" pensando apenas no `bash`, existem vários shells diferentes, cada um com sua história, recursos e casos de uso.


Principais exemplos de shell:
- sh
- bash
- zsh
- ash / dash
- fish

Para saber qual shell você está usando no momento em uma sessão, basta rodar `echo $SHELL` ou `echo "$SHELL"`.

Ex. Comando rodado no Linux Mint 22.3, que é baseado no Ubuntu: 
```bash
echo $SHELL
```
Resultado:
```bash
/bin/bash
```

---

### sh

O **`sh`** (Bourne shell / POSIX sh)

É o shell clássico e o padrão mínimo especificado pela norma POSIX. Em muitas distribuições, `/bin/sh` é um link para outro shell (como dash em sistemas baseados em Debian/Ubuntu ou ash/BusyBox no Alpine Linux).

- **Ponto forte**: máxima portabilidade entre sistemas Unix/Linux e ambientes enxutos (como containers e Alpine).
- **Limitação**: tem menos recursos embutidos em comparação ao _bash_ ou _zsh_ (por exemplo, não tem arrays avançados nem expansão de chaves {1..10} no padrão puro).
- **Quando usar**: scripts que precisam rodar em qualquer sistema, em containers leves ou em ambientes onde apenas sh está garantido.

---

### bash

**`bash`** (Bourne-Again SHell)

É o shell padrão da maioria das distribuições Linux tradicionais (incluindo famílias RHEL/CentOS e muitas instalações interativas). Foi criado como uma evolução compatível com o _sh_, adicionando recursos de conveniência para uso interativo e scripts.

- **Ponto forte**: combina compatibilidade ampla com recursos práticos, como `[[ ... ]]`, arrays, histórico avançado, tab completion e loop aritmético `(( ... ))`.
- **Limitação**: alguns recursos específicos do _bash_ não funcionam se o script for executado com `#!/bin/sh` em um shell estritamente POSIX.
- **Quando usar**: administração Linux no dia a dia, scripts mais ricos em lógica e uso interativo no terminal.

Endereços na web:
- [site oficial](https://www.gnu.org/software/bash/)

---

### zsh

**`zsh`** (Z shell)

Muito popular para uso interativo, inclusive como shell padrão em versões recentes do macOS, e bastante usado por quem gosta de customização avançada no terminal.

- **Ponto forte**: autocompletar poderoso, correção de digitação, globbing avançado e ecossistema rico de temas e plugins (como Oh My Zsh).
- **Limitação**: diferenças sutis de comportamento e sintaxe em relação ao _bash_ podem exigir ajustes ao portar scripts.
- **Quando usar**: trabalho diário no terminal, produtividade interativa e ambientes de desenvolvimento personalizados.

---

### ash / dash

**`ash / dash`** (Almquist shell / Debian Almquist shell)

São shells leves e rápidos, derivados do código do antigo Almquist shell. O **dash** é usado como `/bin/sh` em sistemas como Debian/Ubuntu para acelerar scripts de inicialização, e variantes do ash (via BusyBox) são comuns no Alpine Linux e sistemas embarcados.

Ex. Comando rodado no Linux Mint 22.3, que é baseado no Ubuntu: 
```bash
ls -lh /bin/sh
```
Resultado:
```bash
# Veja que o /bin/sh é um link para o dash
lrwxrwxrwx 1 root root 4 mar 31  2024 /bin/sh -> dash
```

- **Ponto forte**: inicialização rápida e baixo consumo de memória/disco.
- **Limitação**: seguem mais de perto o padrão POSIX simples e não trazem todos os "atalhos" extras do _bash_.
- **Quando usar**: ambientes minimalistas, containers, sistemas embarcados e execução rápida de scripts compatíveis com POSIX.

---

### fish

**`fish`**  (Friendly Interactive SHell)

Um shell moderno focado em experiência interativa amigável logo de cara, sem depender de longos arquivos de configuração para ter recursos visuais e de autocomplete.

- **Ponto forte**: sugestões baseadas no histórico, realce de sintaxe em tempo real e sintaxe mais simples para o uso diário.
- **Limitação**: não é compatível com POSIX/bash, scripts escritos para sh/bash não rodam diretamente nele sem adaptação.
- **Quando usar**: uso interativo no terminal quando deseja-se priorizar ergonomia e legibilidade no dia a dia.

Endereços na web:
- [site oficial](https://fishshell.com/)
- [repositório no GitHub](https://github.com/fish-shell/fish-shell/)

---

### Tabela de comparação dos Shells

| Shell | Estilo / Foco | Compatível com POSIX (`sh`)? | Uso mais comum |
| :--- | :--- | :--- | :--- |
| `sh` | Padrão clássico e portável | Sim (é a base) | Scripts portáveis e ambientes mínimos |
| `bash` | Padrão Linux versátil e completo | Sim (com extensões próprias) | Servidores Linux, automação e terminal |
| `zsh` | Interativo, extensível e moderno | Quase tudo (com diferenças pontuais) | Terminal interativo, macOS e dev |
| `ash` / `dash` | Leve, enxuto e rápido | Sim | Containers, Alpine/embedded e `/bin/sh` |
| `fish` | Ergonomia interativa imediata | Não | Uso interativo no terminal |

---

[Voltar para o sumário do repositírio no README.md](/README.md)

---
