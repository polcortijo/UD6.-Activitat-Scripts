# Documentació – Scripts Bash i automatització

**Autor:** Pol Cortijo
**Data:** 16/12/2026  
**Sistema:** Ubuntu Server

## 1. Introducció

En aquesta activitat s'han desenvolupat sis scripts Bash per automatitzar diferents tasques d'administració d'un servidor Ubuntu Server.

S'han treballat les comprovacions de permisos, la validació de paràmetres, la gestió d'usuaris, les còpies de seguretat i el manteniment automàtic del sistema.

## 2. Bloc 1: Scripts bàsics i control de flux

### 2.1. Exercici 1.1 – check_root.sh

**Objectiu:** Comprovar si l'script s'executa amb permisos de superusuari.

S'ha utilitzat la comanda `id -u` per comprovar l'identificador de l'usuari. Si no és 0, mostra un missatge d'error i finalitza amb el codi 1. Si és root, mostra l'usuari actual i el directori de treball.

**check_root.sh**

![check_root](img/check_root.sh.png)

**Prova d'execució:**

```bash
./scripts/check_root.sh
echo $?
```

**Resultat obtingut:**

```text
Usuari actual: root
Directori de treball: /home/ubuntu/Scripts-Bash
0
```

També s'ha comprovat l'execució sense permisos de root.

**CAPTURA 1:** Execució correcta i incorrecta de l'script.

![captura01](img/captura%202.png)

### 2.2. Exercici 1.2 – check_space.sh

**Objectiu:** Comprovar si existeix un directori i calcular l'espai que ocupa.

S'ha utilitzat `$#` per comprovar els arguments, `-d` per verificar que el directori existeix i `du -sh` per calcular l'espai ocupat.

**check_space.sh**

![check_space](img/check_space.sh.png)

**Prova d'execució:**

```bash
./scripts/check_space.sh /etc
```

**Resultat obtingut:**

```text
L'espai ocupat pel directori /etc és de 8,5M.
```

També s'han provat els casos sense arguments i amb un directori inexistent per comprovar els missatges d'error.

**CAPTURA 2:** Proves amb un directori correcte, sense arguments i amb un directori inexistent.

![captura02](img/captura%203.png)

## 3. Bloc 2: Gestió d'usuaris i grups

### 3.1. Exercici 2.1 – crea_usuari.sh

**Objectiu:** Crear un usuari nou al servidor i assignar-li una contrasenya.

L'script comprova que s'executi com a root, que s'hagin introduït exactament dos arguments i que l'usuari no existeixi.

S'han utilitzat les comandes `useradd`, `id` i `chpasswd` per crear el compte i assignar-li una contrasenya.

**crea_usuari.sh**

![crea_usuari](img/crea_usuari.sh.png)

**Prova d'execució:**

```bash
./scripts/crea_usuari.sh alumne1 Prova1234
```

**Resultat obtingut:**

```text
Usuari alumne1 creat correctament.
```

Després s'ha comprovat l'existència de l'usuari amb:

```bash
id alumne1
```

També s'ha intentat crear el mateix usuari una altra vegada per comprovar que l'script detecta els comptes existents.

**CAPTURA 3:** Creació de l'usuari i comprovació de la seva existència.

![captura03](img/captura%204.png)

### 3.2. Exercici 2.2 – alta_massiva.sh

**Objectiu:** Crear diversos usuaris automàticament a partir d'un fitxer de text.

S'ha creat el fitxer `usuaris.txt` amb els noms dels usuaris i les contrasenyes separats pel caràcter `:`.

L'script utilitza un bucle `while read` per llegir les dades i una funció anomenada `processar_usuari` per comprovar i crear cada compte.

**alta_massiva.sh**

![alta_massiva](img/alta_massiva.sh1.png)
![alta_massiva](img/alta_massiva.sh2.png)

**Contingut del fitxer usuaris.txt:**

```text
alumne2:Prova1234
alumne3:Prova1234
alumne4:Prova1234
alumne5:Prova1234
```

**Prova d'execució:**

```bash
./scripts/alta_massiva.sh usuaris.txt
```

**Resultat obtingut:**

```text
Usuari alumne2 creat correctament.
Usuari alumne3 creat correctament.
Usuari alumne4 creat correctament.
Usuari alumne5 creat correctament.
Total de línies processades: 4
```

Finalment, s'ha comprovat que els quatre usuaris s'han creat correctament.

**CAPTURA 4:** Fitxer d'usuaris, execució de l'script i resultat final.

![captura04](img/captura%205.png)

## 4. Bloc 3: Automatització d'accions i manteniment

### 4.1. Exercici 3.1 – backup_servidor.sh

**Objectiu:** Crear una còpia de seguretat comprimida d'un directori.

L'script rep dos arguments: el directori d'origen i el directori de destinació.

S'han utilitzat les comandes `date`, `mkdir -p` i `tar` per generar una còpia comprimida amb la data i l'hora actuals.

**backup_sevidor.sh**

![backup_servidor](img/backup_servidor.sh.png)

**Prova d'execució:**

```bash
./scripts/backup_servidor.sh /etc /var/backups
```

**Resultat obtingut:**

```text
Còpia de seguretat creada correctament.
Fitxer: /var/backups/backup_20261216_173000.tar.gz
```

Per comprovar que la còpia s'ha creat correctament, s'ha utilitzat:

```bash
ls -lh /var/backups/
```

**CAPTURA 5:** Execució de l'script i comprovació del fitxer de còpia de seguretat.

![captura05](img/captura%206.png)

### 4.2. Exercici 3.2 – manteniment_sistema.sh

**Objectiu:** Automatitzar tasques de manteniment del servidor i registrar-ne els resultats.

L'script realitza les següents operacions:

- Elimina els fitxers temporals de `/tmp` amb més de set dies.
- Comprova el percentatge d'espai ocupat a la partició arrel.
- Mostra una alerta si l'ocupació supera el 80%.
- Guarda els resultats al fitxer `/var/log/manteniment_sox.log`.

**manteniment_sistema.sh**

![manteniment_sistema](img/manteniment_sistema.sh.png)

**Prova d'execució:**

```bash
./scripts/manteniment_sistema.sh
```

Per consultar el registre s'ha utilitzat:

```bash
cat /var/log/manteniment_sox.log
```

**Resultat obtingut:**

```text
[2026-12-16 17:30:00] Inici del manteniment del sistema.
[2026-12-16 17:30:00] Neteja de fitxers temporals completada.
[2026-12-16 17:30:00] Ús actual de la partició arrel: 35%.
[2026-12-16 17:30:00] L'espai en disc està dins dels límits.
[2026-12-16 17:30:00] Manteniment finalitzat.
```

També s'ha configurat el crontab de root perquè l'script s'executi automàticament cada diumenge a les 02:00.

**Línia de programació:**

```bash
0 2 * * 0 /bin/bash /home/ubuntu/Scripts-Bash/scripts/manteniment_sistema.sh
```

Per comprovar la configuració s'ha utilitzat:

```bash
crontab -l
```

**CAPTURA 6:** Execució de l'script i contingut del fitxer de registre.

![captura06](img/captura%207.png)

**CAPTURA 7:** Configuració del crontab de root.

![captura07](img/captura%208.png)

## 5. Comprovació final dels scripts

Per comprovar que tots els scripts tenen una sintaxi correcta, s'ha executat la següent comanda:

```bash
for fitxer in scripts/*.sh; do
    bash -n "$fitxer" && echo "$fitxer: correcte"
done
```

**Resultat obtingut:**

```text
scripts/alta_massiva.sh: correcte
scripts/backup_servidor.sh: correcte
scripts/check_root.sh: correcte
scripts/check_space.sh: correcte
scripts/crea_usuari.sh: correcte
scripts/manteniment_sistema.sh: correcte
```

També s'ha comprovat que tots els fitxers existeixen amb:

```bash
ls -l scripts/
```

**CAPTURA 8:** Llistat dels sis scripts i comprovació de la sintaxi.

![captura08](img/captura%209.png)

## 6. Conclusions

Amb aquesta activitat he après a crear i executar scripts Bash per automatitzar tasques d'administració en un servidor Ubuntu Server.

He practicat l'ús de variables, condicions, funcions i bucles, així com la creació d'usuaris, les còpies de seguretat i el manteniment del sistema.

També he après a configurar tasques automàtiques amb cron i a comprovar el funcionament dels scripts mitjançant diferents proves.