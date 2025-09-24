# SFTP Test Server com Docker

Este projeto cria um **servidor SFTP de teste** usando Docker, com suporte a:

- Usuário com **senha** (`testuser:password`)  
- Usuário com **chave SSH**  
- **Chroot jail** para segurança (o usuário fica preso ao seu diretório)  
- **Persistência de arquivos** no host  
- Compatível com **FileZilla** ou qualquer cliente SFTP  

---




---

## Passo 1 – Gerar chave SSH

No host, crie um par de chaves para login via chave:

```bash
ssh-keygen -t rsa -b 4096 -f ./keys/id_rsa -N ""
cp ./keys/id_rsa.pub ./keys/authorized_keys
```

## Passo 2 – Preparar diretório de upload

```bash
mkdir -p ./sftp-data
sudo chown 1000:1001 ./sftp-data
sudo chmod 755 ./sftp-data
```

- UID 1000 e GID 1001 correspondem ao usuário testuser dentro do container

## Passo 3 – Build e subir o container

```bash
docker compose build
docker compose up -d
```


## Passo 4 – Conectar ao servidor SFTP Bash

### Via senha
Host: `localhost`\
Porta: `2222`\
Usuário: `testuser`\
Senha: `password`\
Diretório: `/upload`

### Via chave SSH
Host: `localhost`\
Porta: `2222`\
Usuário: `testuser`\
Chave privada: `./keys/id_rsa`\
Diretório: `/upload`

**Lembre-se: o usuário só pode gravar dentro de /upload, não tente criar pastas diretamente no `./`**

## Parar e remover o container

```bash 
docker compose down
```

Para parar sem remover: 
```bash 
docker compose stop
``` 

Para reiniciar: 

```bash 
docker compose start
```
