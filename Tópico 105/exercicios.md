# Exercícios: Tópico 105 (Shell e scripts)
---

## Bloco 1 (105.1: Ambiente shell)

### Questão 1 (alternativa única)

O usuário `mateus` abre uma sessão de **login** interativa no `bash` em um console de texto. Existem os arquivos `~/.bash_profile`, `~/.bash_login` e `~/.profile` na home dele. Além do `/etc/profile`, quais arquivos do usuário o `bash` lê?

- **A)** Os três, nesta ordem: `~/.bash_profile`, `~/.bash_login`, `~/.profile`
- **B)** Somente `~/.bash_profile`
- **C)** `~/.bash_profile` e `~/.profile`
- **D)** Somente `~/.bashrc`
- **E)** Somente `~/.profile`


Resposta: B
---

### Questão 2 (múltipla escolha, marque **2**)

Quais **DOIS** dos itens abaixo são lidos **apenas** por shells de **login** (e não por um `bash` interativo comum aberto dentro de um terminal já logado)?

- **A)** `/etc/profile`
- **B)** `~/.bashrc`
- **C)** `~/.bash_profile`
- **D)** `/etc/skel/.bashrc`
- **E)** `~/.bash_aliases`

Resposta: A C
---

### Questão 3 (digitação)

Digite **um único comando** que **acrescente** o diretório `/opt/bin` ao **final** da variável `PATH` do shell atual, de modo que os processos filhos também herdem o novo valor.

```
$ __PATH=$PATH:/opt/bin_________________
```

---

### Questão 4 (alternativa única)

Qual das opções define corretamente, no `bash`, uma função chamada `ll` que executa `ls -l` repassando todos os argumentos recebidos?

- **A)** `function ll { ls -l "$@"; }`
- **B)** `ll() { ls -l "$@" }`
- **C)** `ll = ls -l "$@"`
- **D)** `alias ll() = 'ls -l'`
- **E)** `def ll { ls -l "$@"; }`

Resposta: A
---

### Questão 5 (alternativa única)

Sobre o diretório `/etc/skel`, qual afirmação está **correta**?

- **A)** Seu conteúdo é copiado para a home de novos usuários criados com `useradd -m`, e alterações posteriores nele não afetam usuários já existentes.
- **B)** Seu conteúdo é reaplicado à home do usuário a cada login.
- **C)** Contém o arquivo `/etc/profile` usado como modelo.
- **D)** É consultado somente pelo comando `su -`.
- **E)** Seu conteúdo é copiado mesmo quando se usa `useradd` sem a opção `-m` ou `-k`.

Resposta: A

### Questão 6 (alternativa única)

Observe o script:

```bash
#!/bin/bash
for i in $(seq 3 -1 1); do
    echo -n "$i "
done
```

Qual é a saída exibida (o prompt aparece logo em seguida, na mesma linha)?

- **A)** `1 2 3`
- **B)** `3 2 1`
- **C)** `3 2 1 0`
- **D)** `2 1`
- **E)** Erro de sintaxe: `seq` não aceita incremento negativo

Resposta: B
---

### Questão 7 (múltipla escolha, marque **2**)

Considere que `/etc/passwd` existe, é um arquivo regular e **não** é um link simbólico. Quais **DOIS** comandos terminam com status de saída **0**?

- **A)** `test -f /etc/passwd`
- **B)** `[ -d /etc/passwd ]`
- **C)** `[ -n /etc/passwd ]`    # Pegadinha do -n (testa a string)
- **D)** `[ -z /etc/passwd ]`
- **E)** `test -L /etc/passwd`

---

Resposta: A C
### Questão 8 (digitação)

Escreva **uma única linha** que execute `/usr/local/bin/sync.sh` e, **somente se ele terminar com status diferente de zero**, envie um e-mail ao superusuário (`root`) com o assunto `FALHA` e o corpo `sync falhou`, usando o comando `mail`.

```
$ _/usr/local/bin/sync.sh || echo "sync falhou" | mail -s "FALHA" root___
```

---

### Questão 9 (alternativa única)

O arquivo `/usr/local/bin/rel.sh` tem a primeira linha `#!/bin/bash`, permissões `-rw-r--r--` e pertence a `root`. Um usuário comum executa os comandos abaixo. Qual afirmação está **correta**?

- **A)** `./rel.sh` funciona, pois o *shebang* dispensa a permissão de execução.
- **B)** `./rel.sh` falha com "Permission denied", mas `bash rel.sh` funciona, pois só precisa de leitura.
- **C)** Ambos falham, pois o arquivo não tem o bit `x`.
- **D)** `sh rel.sh` falha, pois o *shebang* exige `bash`.
- **E)** `./rel.sh` funciona se executado por `root`, mesmo sem nenhum bit `x`.

Resposta: B
---

### Questão 10 (múltipla escolha, marque **2**)

Sobre permissões de scripts e o bit SUID, quais **DOIS** itens estão corretos?

- **A)** No Linux, o bit SUID em um script interpretado (com *shebang*) é ignorado pelo kernel: o script não passa a rodar com os privilégios do dono.
- **B)** `chmod u+s script.sh` faz o script sempre rodar como seu dono, em qualquer sistema Unix.
- **C)** `chmod 4755 script.sh` define o bit SUID, além de `rwxr-xr-x`.
- **D)** `chmod 2755 script.sh` define o bit SUID.
- **E)** `chmod +t script.sh` define o bit SUID.

Resposta: A C

### Questão 11 (múltipla escolha, marque **3**)
 
Em um `bash` interativo existe o alias `alias ls='ls --color=auto -l'`. Quais **TRÊS** dos comandos abaixo executam o `ls` **sem** expandir o alias?
 
- **A)** `\ls`
- **B)** `command ls`
- **C)** `"ls"`
- **D)** `alias -r ls`
- **E)** `ls --no-alias`
 
Resposta: A B C
---
 
### Questão 12 (alternativa única)
 
O arquivo `~/ajustes.sh` tem permissão de execução e contém:
 
```bash
#!/bin/bash
cd /tmp
export REGIAO=sul
```
 
O usuário está em `/home/mateus` e a variável `REGIAO` não existe. Ele executa `. ~/ajustes.sh` (ponto, espaço, caminho). Depois disso, qual afirmação está **correta**?
 
- **A)** O diretório atual continua `/home/mateus` e `REGIAO` não existe, pois o script roda em um subshell.
- **B)** O diretório atual é `/tmp` e `REGIAO` vale `sul` no shell atual.
- **C)** O diretório atual continua `/home/mateus`, mas `REGIAO` vale `sul`, pois foi exportada.
- **D)** O diretório atual é `/tmp`, mas `REGIAO` não existe, pois `export` só vale em arquivos de login.
- **E)** O comando falha, pois o ponto exige o *shebang* `#!/bin/sh`.
 
 Resposta B
---
 
### Questão 13 (alternativa única)
 
Observe os comandos:
 
```bash
N=3
echo '$N' "$N" `echo $N` $((N*2))
```
 
Qual é a saída?
 
- **A)** `$N 3 3 6`
- **B)** `3 3 3 6`
- **C)** `$N $N 3 6`
- **D)** `$N 3 echo 3 6`
- **E)** `$N 3 3 N*2`
 
 Resposta: A
---
 
### Questão 14 (digitação)
 
A última linha de um script de inicialização deve iniciar o programa `/usr/bin/htop` **substituindo** o processo do próprio shell, ou seja, **sem** criar um processo filho. Digite essa linha.
 
```
$ __exec /usr/bin/htop______
```
 
---
 
### Questão 15 (alternativa única)
 
Sobre `env`, `set`, `export` e `unset` no `bash`, qual afirmação está **correta**?
 
- **A)** `env`, sem argumentos, lista todas as variáveis do shell, incluindo as não exportadas e as funções.
- **B)** `set`, sem argumentos, lista as variáveis e funções do shell, incluindo as não exportadas.
- **C)** `unset VAR` apenas esvazia o valor de `VAR`, que continua definida (equivale a `VAR=`).
- **D)** `export`, sem argumentos, não imprime nada.
- **E)** `export VAR` cria uma cópia de `VAR` que fica independente da variável original.
 
 Resposta: B
  
---
 
### Questão 16 (alternativa única)
 
Um administrador quer que a variável `PROXY=http://proxy.local:3128` seja definida para **todos os usuários** que abrirem uma sessão de **login** no `bash`, sem editar o `/etc/profile`. Qual afirmação sobre o diretório `/etc/profile.d/` está **correta**?
 
- **A)** Ele deve criar um arquivo `*.sh` nesse diretório; o `/etc/profile` lê (com `source`) os arquivos `.sh` dali em shells de login.
- **B)** Os arquivos desse diretório são lidos por **todo** shell interativo, inclusive os que não são de login, por meio do `~/.bashrc` de cada usuário.
- **C)** Os arquivos desse diretório só afetam o usuário `root`.
- **D)** Os arquivos são executados como processos filhos, portanto uma variável definida neles não chega ao shell do usuário.
- **E)** Os arquivos desse diretório têm precedência sobre o `~/.bash_profile`, que passa a ser ignorado.
 
 Resposta: A
---
 
### Questão 17 (alternativa única)
 
Qual é a saída produzida pela linha abaixo?
 
```bash
false && echo 1 || echo 2; true || echo 3 && echo 4
```
 
- **A)** `2` e `4`, cada um em uma linha
- **B)** `1` e `3`
- **C)** Somente `2`
- **D)** `2`, `3` e `4`, cada um em uma linha
- **E)** Somente `4`
 
 Resposta: A (dúvida)
---
 
### Questão 18 (múltipla escolha, marque **2**)
 
O script `s.sh` é executado assim:
 
```bash
./s.sh "a b" c
```
 
Quais **DOIS** itens abaixo estão corretos?
 
- **A)** `$#` vale `2`.
- **B)** `"$*"` expande para **duas** palavras separadas: `a b` e `c`.
- **C)** `"$@"` expande para **duas** palavras separadas: `a b` e `c`.
- **D)** `$0` vale `a b`.
- **E)** `$?` vale `2`.
 
 Resposta: A C (Dúvida na B)
---
 
### Questão 19 (digitação)
 
Complete a última linha do trecho abaixo para que o laço leia o arquivo `/etc/passwd` **linha a linha** (o redirecionamento deve ficar depois do `done`). Digite **somente** o que falta após o `done`.
 
```bash
while IFS=: read usuario _ uid _; do
    echo "$usuario tem UID $uid"
done ___< /etc/passwd_______
```
 
---
 
### Questão 20 (alternativa única)
 
Qual dos comandos abaixo termina com status de saída **0**?
 
- **A)** `[ 10 \< 9 ]`
- **B)** `[ 10 -lt 9 ]`
- **C)** `[ 10 = 10.0 ]`
- **D)** `[ 10 -eq 10.0 ]`
- **E)** `[ -z "10" ]`
 
 Resposta: A
---