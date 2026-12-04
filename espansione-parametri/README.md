# l'espansione dei parametri in bash

📺 [il video su YouTube](https://www.youtube.com/watch?v=EmvFLRQDPos) · 📝 [l'articolo su www.thelinuxnerd.it](https://www.thelinuxnerd.it/gnu-linux-lespansione-dei-parametri-in-bash/)

## installazione

```
sudo apt install bash
```
di solito è già installato.

Con `$variabile` la shell sostituisce il nome col valore. Con le graffe `${...}` si possono fare molte cose in più:
valori di default, controlli, estrarre o sostituire pezzi di stringa, cambiare maiuscole e minuscole.
Tutti gli esempi sono in [espansione-parametri.sh](espansione-parametri.sh).

## esempio #1
Espansione semplice, con e senza graffe:

```
v=123
echo $v
echo ${v}
```

## esempio #2
Valore di default: se la variabile non è impostata viene mostrata la stringa dopo il meno:

```
echo ${v-undefined}
echo ${x-undefined}
```

## esempio #3
Assegnazione di default. I due punti sono un comando che non fa niente, serve solo a far scattare l'espansione:

```
: ${v:=prova}
echo $v
: ${x:=prova}
echo $x
```

## esempio #4
Errore se il parametro non è impostato. In uno script lo interrompe, quindi è un buon controllo di sicurezza:

```
: ${x:?errore}
: ${z:?errore}
```

## esempio #5
Il contrario: un valore solo se la variabile è impostata:

```
echo ${x:+OK}
echo ${n:+OK}
```

## esempio #6
Sottostringa. Un numero dopo i due punti salta quei caratteri, un secondo numero dice quanti prenderne.
Con il segno meno si conta dalla fine (attenzione allo spazio prima del meno):

```
s=01234567890abcdefgh
echo ${s:7}
echo ${s:7:3}
echo ${s:7:-5}
echo ${s: -5}
echo ${s: -5:2}
echo ${s: -5:-2}
```

## esempio #7
Variabili che iniziano con un prefisso e lunghezza del valore:

```
var1=A1
var2=A2
echo ${!var@}
echo ${#var1}
```

## esempio #8
Sottrarre una stringa da sinistra. Il cancelletto singolo toglie il pezzo più corto, il doppio il più lungo.
Per cercare un carattere serve l'asterisco:

```
es=123abc456def123ghi
echo ${es#12}
echo ${es#*12}
echo ${es##*12}
```

## esempio #9
Sottrarre da destra con la percentuale (singola o doppia):

```
es=xyz123abc456def123ghi
echo ${es%ghi}
echo ${es%123*}
echo ${es%%123*}
```

## esempio #10
Sostituire sottostringhe. Una barra sostituisce la prima occorrenza, due barre tutte.
Con `#` si ancora all'inizio, con `%` alla fine:

```
echo ${es/123/XXX}
echo ${es//123/XXX}
echo ${es/#xyz/XXX}
echo ${es/%ghi/XXX}
```

## esempio #11
Maiuscole con l'accento circonflesso (una lettera o tutta la stringa, o solo certe lettere):

```
es=abc123abc456def123ghi
echo ${es^}
echo ${es^^}
echo ${es^a}
echo ${es^^b}
```

## esempio #12
Minuscole con la virgola, stesso schema:

```
es=ABC123ABCabc456defDEF
echo ${es,}
echo ${es,,}
echo ${es,A}
echo ${es,,B}
```

## esempio #13
Applicazioni pratiche sui nomi di file: estensione, nome senza estensione, cambio estensione:

```
f=documento.2024.txt
echo ${f##*.}
echo ${f%.*}
echo ${f/txt/bak}
echo ${f//./-}
```
