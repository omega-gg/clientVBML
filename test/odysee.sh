#!/bin/sh
set -e

#--------------------------------------------------------------------------------------------------
# Functions
#--------------------------------------------------------------------------------------------------

test()
{
    echo "$1 $2"

    # NOTE: We don't want to output anything by default.
    if ./clientVBML "$2" > /dev/null 2>&1; then
        echo "[OK]"
    else
        echo "FAIL"
    fi

    echo ""
}

#--------------------------------------------------------------------------------------------------
# Requests
#--------------------------------------------------------------------------------------------------

echo "--- odysee ---"
echo ""

test "TRACK" "https://odysee.com/@Odysee:8/FutureofOdyseeVideo:0"

test "TRACK HLS" \
     "https://odysee.com/165---spiritual-war-1:a6acf6cf4330c44019005d72e291b6dcbdb445dc"

test "TRACK FILE" \
     "https://odysee.com/saturn-cult-world-order.-parts-1-to-5.-:5974d8395957f9c48a997b5d495ac6661443376e"
