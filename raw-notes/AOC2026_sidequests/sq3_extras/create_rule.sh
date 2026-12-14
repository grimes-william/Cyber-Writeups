#!/bin/bash

> sq3.rule
echo ":" >> sq3.rule
echo "c" >> sq3.rule

symbols=('!' '@' '#' '$' '%' '^' '&' '*' '(' ')' '-' '_' '=' '+' '?' '.')

for x in $(seq 1980 2026); do
  n1=${x:0:1}; n2=${x:1:1}; n3=${x:2:1}; n4=${x:3:1}

  echo "\$${n1}\$${n2}\$${n3}\$${n4}" >> sq3.rule
  echo "c \$${n1}\$${n2}\$${n3}\$${n4}" >> sq3.rule

  for s in "${symbols[@]}"; do
    echo "\$${n1}\$${n2}\$${n3}\$${n4}\$${s}" >> sq3.rule
    echo "c \$${n1}\$${n2}\$${n3}\$${n4}\$${s}" >> sq3.rule
  done
done