#!/bin/bash

echo "[1] os-release:"
cat /etc/os-release | grep "PRETTY_NAME" | cut -d'"' -f2
echo ""

echo "[2] bash users:"
grep '/bin/bash$' /etc/passwd | cut -d: -f1
echo ""

echo "[3] open ports:"
ss -tuln
echo ""
