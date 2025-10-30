# Makefile для компиляции C-программы

program: program.c
	gcc -o program program.c

clean:
	rm -f program
