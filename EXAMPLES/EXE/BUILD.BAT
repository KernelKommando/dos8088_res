@ECHO OFF
SET filename=MAIN
jwasm -bin -c %filename%.ASM
COPY %filename%.BIN %filename%.COM
DEL %filename%.BIN