#!/bin/bash
# esempi di espansione dei parametri

echo "--- espansione semplice"
v=123
echo $v
echo ${v}

echo "--- valore di default"
echo ${v-undefined}
echo ${x-undefined}

echo "--- assegnazione di default"
: ${v:=prova}
echo $v
: ${x:=prova}
echo $x

echo "--- errore se non settato (in subshell, altrimenti lo script si ferma)"
(: ${x:?errore})
(: ${z:?errore}) 2>&1

echo "--- messaggio se settato"
echo ${x:+OK}
echo ${n:+OK}

echo "--- sottostringa"
s=01234567890abcdefgh
echo ${s:7}
echo ${s:7:3}
echo ${s:7:-5}
echo ${s: -5}
echo ${s: -5:2}
echo ${s: -5:-2}

echo "--- nomi di variabili con prefisso"
var1=A1
var2=A2
echo ${!var@}

echo "--- lunghezza"
echo ${#var1}

echo "--- sottrazione da sinistra"
es=123abc456def123ghi
echo ${es#12}
echo ${es#*12}
echo ${es##*12}

echo "--- sottrazione da destra"
es=xyz123abc456def123ghi
echo ${es%ghi}
echo ${es%123*}
echo ${es%%123*}

echo "--- sostituzione"
echo ${es/123/XXX}
echo ${es//123/XXX}
echo ${es/#xyz/XXX}
echo ${es/%ghi/XXX}

echo "--- maiuscole e minuscole"
es=abc123abc456def123ghi
echo ${es^}
echo ${es^^}
echo ${es^a}
echo ${es^^b}
es=ABC123ABCabc456defDEF
echo ${es,}
echo ${es,,}
echo ${es,A}
echo ${es,,B}

echo "--- nomi di file"
f=documento.2024.txt
echo ${f#*.}
echo ${f##*.}
echo ${f%.*}
echo ${f/txt/bak}
echo ${f/./-}
echo ${f//./-}
