#!/bin/bash

PASS=0
FAIL=0
KLAIDOS=0

# su 0

OUT=$(./kaina.sh 0)
KODAS=$?

if [[ $OUT == 0 ]]; then
	echo "+ Testas su 0 gavo $OUT, teisingai"
	((PASS++))
else
	echo "- Testas su 0 gavo $OUT, neteisingai"
	((FAIL++))
	((KLAIDOS++))
fi


#./kaina.sh 30

OUT=$(./kaina.sh 30)
KODAS=$?

if [[ $OUT == 0 ]]; then
	echo "+ Testas su 30 gavo $OUT, teisingai"
	((PASS++))
else
	echo "- Testas su 30 gavo $OUT, neteisingai"
	((FAIL++))
	((KLAIDOS++))
fi

#./kaina.sh 31

OUT=$(./kaina.sh 31)

KODAS=$?

if [[ $OUT == 2 ]]; then
	echo "+ Testas su 31 gavo $OUT, teisingai"
	((PASS++))
else
	echo "- Testas su 31 gavo $OUT, neteisingai"
	((FAIL++))
	((KLAIDOS++))
fi


#./kaina.sh 120


OUT=$(./kaina.sh 120)
KODAS=$?

if [[ $OUT == 2 ]]; then
	echo "+ Testas su 120 gavo $OUT, teisingai"
	((PASS++))
else
	echo "- Testas su 120 gavo $OUT, neteisingai"
	((FAIL++))

	((KLAIDOS++))
fi


#./kaina.sh 121


OUT=$(./kaina.sh 121)
KODAS=$?

if [[ $OUT == 5 ]]; then
	echo "+ Testas su 121 gavo $OUT, teisingai"
	((PASS++))
else
	echo "- Testas su 121 gavo $OUT, neteisingai"
	((FAIL++))
	((KLAIDOS++))
	
fi

# be argumento

OUT=$(./kaina.sh 2>&1 >/dev/null)
KODAS=$?

if [ "$OUT" = "Naudojimas: ./kaina.sh MINUTES" ] && [ "$KODAS" == "2" ]; then
	echo "+ Testas be argumento gavo instrukcija ir kodas buvo $KODAS, teisingai"
	((PASS++))
else
	echo "Testas be argumento negavo instrukcijos ir kodas buvo $KODAS, neteisingai"
	((FAIL++))
	((KLAIDOS++))
fi

if [[ $KLAIDOS -gt 0 ]]; then
	echo "Rasta klaidu, testas nepavyko"
	exit 1
fi


