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

echo "--- tiktok ---"
echo ""

test "TRACK" "https://www.tiktok.com/@tiktok/video/7106594312292453675"

test "FEED" "https://www.tiktok.com/@tiktok"

# NOTE: Videos with hashtags, each hashtag comes with its own 'id' and 'desc'.
test "FEED HASHTAGS" "https://www.tiktok.com/@ciaoambino"
