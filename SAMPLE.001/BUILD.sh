#!/bin/bash

filename=MAIN
jwasm -bin -c $filename.ASM
mv $filename.BIN $filename.COM
