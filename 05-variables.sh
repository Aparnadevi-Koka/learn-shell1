#!/bin/bash

START_TIME = $(date +%s)
echo "script started execution at: "

sleep 10
END_TIME = $(date +%s)
echo "script completed execution at: "

TOTAL_TIME=$(($END_TIME-$START_TIME))

echo "total time: $TOTAL_TIME"
