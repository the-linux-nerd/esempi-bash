# espansione delle parentesi in Bash

📺 [il video su YouTube](https://www.youtube.com/watch?v=Af0FqaLEcGQ) · 📝 [l'articolo su www.thelinuxnerd.it](https://www.thelinuxnerd.it/gnu-linux-espansione-delle-parentesi-in-bash/)

## installazione

```
sudo apt install bash
```
di solito è già installato.

La brace expansion genera stringhe arbitrarie a partire da una lista o da una sequenza fra parentesi graffe.
Serve per nomi di file, cartelle, qualsiasi elenco. Lo script con tutti gli esempi è [espansione-parentesi.sh](espansione-parentesi.sh).

## esempio #1
Senza graffe echo ripete l'argomento. Con le graffe genera una stringa per ogni elemento della lista separata da virgole:

```
echo file.txt
echo file{a,b,c}.txt
```

## esempio #2
Funziona con qualsiasi stringa. Per inserire uno spazio serve l'escape con il backslash:

```
echo Ciao\ {Mario,Luca}
```

## esempio #3
Al posto della virgola, il doppio punto genera una sequenza. Qui i nomi da file1 a file6:

```
echo file{1..6}.txt
```

## esempio #4
Un secondo doppio punto indica il passo. Da 1 a 6 con passo 2 si ottengono solo 1, 3 e 5:

```
echo file{1..6..2}.txt
```

## esempio #5
Le sequenze possono essere anche alfabetiche. Lettere da a a e con passo 1:

```
echo {a..e..1}
```
